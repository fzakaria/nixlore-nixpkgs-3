From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs elpy package with python dependencies
Date: Wed, 22 May 2019 14:01:21 +0000
Message-ID: <61885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61885
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Elpy is a popular extension to the python mode in emacs. Currently the setup is tricky because the mode requires several python packages to be in the python path. Currently am stuck on how to properly do this. How to have these packages be within the PYTHONPATH of emacs?

cc: @ardumont you opened an issue earlier somewhat about this https://github.com/NixOS/nixpkgs/issues/10072

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61885
