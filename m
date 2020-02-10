From: "guaraqe" <guaraqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merging JupyterWith in Nixpkgs
Date: Mon, 10 Feb 2020 12:26:57 +0000
Message-ID: <79703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79703
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am the maintainer of [JupyterWith](https://github.com/tweag/jupyterWith), a system for setting up JupyterLab severs in a deterministic way using Nix, and I would like to work on a PR to merge it in Nixpkgs. This would give access to many Jupyter kernels to standard Nix users. I have been tracking my progress inside the project in this issue: https://github.com/tweag/jupyterWith/issues/71

I am opening this issue in order to ask some questions:

- I plan to do most of the work inside the current [Jupyter folder](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/jupyter). Is this the appropriate place for doing it?

- It may happen that we need to override some global packages so that they work correctly with Jupyter. What is the correct way for doing that? As an user, I use overlays, but this doesn't seem to make sense inside Nixpkgs. Maybe standard overrides? Should these overridden packages available only locally or also globally?

- I would like to add tests to every Jupyter kernel, which will involve running Jupyter on a sample Notebook. What would be the appropriate location for theses tests?

All feedback is welcome. As soon as I start the pull request, I will link it here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79703
