From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: versioned pythonX.Y- prefix
Date: Tue, 07 Jan 2014 02:50:52 +0000
Message-ID: <1468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1468
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most python packages seem to use a versioned prefix, e.g. python2.7-. Some modules don't, e.g. python-tkinter, python-pyaudio.

I think all packages should use a versioned prefix (in contrast to apps, that should not use a prefix, see #1466).

Having all packages use a versioned prefix we could also enable recursion for python2.6 and python3.2 though this might be a separate discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1468
