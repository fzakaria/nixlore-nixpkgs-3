From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: extras_require in python packages
Date: Fri, 07 Jun 2019 18:10:43 +0000
Message-ID: <62833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62833
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Certain packages will have a [`extras_require`](https://setuptools.readthedocs.io/en/latest/setuptools.html#declaring-extras) in `setup.py`.

Currently I've advised people to follow the convention of adding an option like
`with$extra_name` following the name used for the feature in `setup.py`.

See [mailman-rss](https://github.com/NixOS/nixpkgs/blob/b5f3b7db524788400de609e45fc150b941c501f7/pkgs/development/python-modules/mailman-rss/default.nix#L1) for example. (https://github.com/kyamagu/mailman-rss/blob/master/setup.py#L45).

Is this something to document specifically for Python in nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62833
