From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Make build options configurable
Date: Sun, 23 Feb 2020 17:13:22 +0000
Message-ID: <53222.c590092266@nixpkgs.nixlore.dev>
In-Reply-To: <53222@nixpkgs.nixlore.dev>
References: <53222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53222#issuecomment-590092266
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'd vote for adding another build flavor for systemd in `all-packages.nix` perhaps to be named `systemdLite` and/or `systemdFull` with less / more features enabled / disabled.
