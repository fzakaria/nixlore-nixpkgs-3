From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] ipython: 3.2 -> 4.0
Date: Fri, 14 Aug 2015 21:42:06 +0000
Message-ID: <9254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9254
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR features [The Big Split](https://blog.jupyter.org/2015/08/12/first-release-of-jupyter/)

> IPython 3 was the last major monolithic release of IPython containing all of the language-agnostic code, such as the notebook, which is moving under the new name Jupyter. As part of that process, we have created several discrete packages for each component - nbformat for the notebook format, nbconvert for the notebook conversion machinery, notebook for the HTML notebook application, etc.

This PR includes all dependencies needed.
`ipython` is now a small package. If you want to have the notebook, you need to install
`pythonXXPackages.notebook`
and if you want to have the qtconsole. you need to install
`pythonXXPackages.qtconsole`

Guess I now need to rebase onto master because of the earlier update to `ipython 3.2.1`

cc maintainers @bjornfor @jgeerds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9254
base-commit: c2de55e6f85071052e965c309cb5dd694bbed59d
