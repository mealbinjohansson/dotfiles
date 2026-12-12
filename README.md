# Introduction to my (Albin's) dotfiles

These are my personal dotfiles, tuned to my own liking and workflow. The
project is a bare repository, tracking files outside of the git repository's
directory.

# Set up dotfiles

Begin by cloning the bare repository using ssh with the following command:

```fish
git clone --bare git@github.com:mealbinjohansson/dotfiles.git "$HOME/.dotfiles"
```

In order to make it easier to work with the bare repository you can add an
alias for the dotfiles repo to your shell. This is an example of how to add the
alias in the fish shell:

```fish
alias dotfiles 'git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
````

Now that we can run commands against the bare repository easily you can
checkout the repository to receive it's files. You might get conflicts which
you will have to solve before using the repo. The following command can now be
used to checkout.

```fish
dotfiles checkout
```

Lastly we need to configure the bare repo to not show all untracked files in
the status. This does mean that you will have to remember to add new files you
want to track yourself. This can be configured in git with the following
command assuming the alias for dotfiles has been set.

```fish
dotfiles config --local status.showUntrackedFiles no
```

# Contributing

I don't really want you contributing, these are my dotfiles! Although, feel
free to fork my dotfiles. And of course, suggestions are always appreciated.
