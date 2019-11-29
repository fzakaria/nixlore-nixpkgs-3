From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: Unify with pythonPackages.pybind11
Date: Fri, 29 Nov 2019 07:29:22 +0000
Message-ID: <74302.c559688866@nixpkgs.nixlore.dev>
In-Reply-To: <74302@nixpkgs.nixlore.dev>
References: <74302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74302#issuecomment-559688866
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thx. Gave sasview a glance. Looks like the wxPython installation in general is at fault since it's site-packages directory contains a "build" directory.
