From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Specify /bin/sh shell when running a bourne shell script as the user
Date: Sun, 10 May 2020 19:03:49 +0000
Message-ID: <87414.c626373737@nixpkgs.nixlore.dev>
In-Reply-To: <87414@nixpkgs.nixlore.dev>
References: <87414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87414#issuecomment-626373737
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this expected to be runnable interactively? If yes, https://github.com/NixOS/nixpkgs/issues/1424 might probably apply if the terminal emulator is used inside a graphical session with OpenGL.
