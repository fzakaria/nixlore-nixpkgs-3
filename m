From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: 2.9 -> 2.9.4 and support for qt5
Date: Thu, 05 Jan 2017 09:06:13 +0000
Message-ID: <21634.c270595998@nixpkgs.nixlore.dev>
In-Reply-To: <21634@nixpkgs.nixlore.dev>
References: <21634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21634#issuecomment-270595998
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nox-review``` works, although on master it fails with ```octave```, but that is due to a separate octave issue. Compilation fails on master for octave 4.0.3 but 4.0.1 is fine.

 If I test against the previous version of octave, everything compiles.
