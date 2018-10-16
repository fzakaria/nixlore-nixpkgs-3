From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git pull fails with libc linking error in combinations with PKCS11 support for SSH
Date: Tue, 16 Oct 2018 15:42:02 +0000
Message-ID: <48573.c430288051@nixpkgs.nixlore.dev>
In-Reply-To: <48573@nixpkgs.nixlore.dev>
References: <48573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48573#issuecomment-430288051
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `nix-channel --update` seems to have fixed it...
