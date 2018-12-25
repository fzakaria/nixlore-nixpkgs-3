From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqt5: fix sip dependency
Date: Tue, 25 Dec 2018 23:23:08 +0000
Message-ID: <52613.c449878828@nixpkgs.nixlore.dev>
In-Reply-To: <52613@nixpkgs.nixlore.dev>
References: <52613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52613#issuecomment-449878828
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `tortoisehg` which uses `pyqt4` rather than `pyqt5`.
