From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] vpython: init at 6.11
Date: Fri, 31 Jul 2015 10:15:57 +0000
Message-ID: <9064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9064
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VPython is the Python programming language plus a 3D graphics module
called "visual" originated by David Scherer in 2000. VPython makes it
easy to create navigable 3D displays and animations, even for those with
limited programming experience.

http://vpython.org/

Note that there is a warning when importing 'visual':

> > > import visual
> > >   /nix/store/...-wxPython-3.0.0.0/lib/python2.7/site-packages/wx-3.0-gtk2/wx/_core.py:16632:
> > >   UserWarning: wxPython/wxWidgets release number mismatch
> > >     warnings.warn("wxPython/wxWidgets release number mismatch")

Also, the main reason this is WIP: the gui is all grey, there are no 3D objects (FIXME).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9064
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
