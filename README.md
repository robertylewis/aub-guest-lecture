# AUB Metaprogramming lecture

In this repository, you'll find Lean files for my guest lecture at AUB.
These materials are based off of my course [CS1715](https://browncs1715.github.io/)
and Heather Macbeth's [metaprogramming tutorial](https://github.com/hrmacbeth/metaprogramming).

## Using this repository

This repository is a [Lean project](https://leanprover-community.github.io/install/project.html). There are some basic steps you should take at the beginning to set it up. These only need to be done once.

### Setup

We assume that you have installed:

- `git`
- `lean` (via `elan`)
- VSCode and the Lean extension

following our [course setup instructions](https://browncs1715.github.io/setup.html).

To set up this project, run:

```bash
git clone https://github.com/robertylewis/aub-guest-lecture.git
cd aub-guest-lecture
lake exe cache get
```

When you open VSCode, make sure that you use the **Open Folder** feature
to open the entire `aub-guest-lecture` directory,
instead of opening individual files.
The easiest way to do this is from the command line:

```bash
cd aub-guest-lecture
code .
```

But `File -> Open Folder...` works fine too.

### Codespaces setup

If you are using GitHub Codespaces, you can ignore all of the above. Open your codespace and get to work; all of these setup steps are done for you!
