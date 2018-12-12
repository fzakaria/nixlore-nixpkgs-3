From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace nscd caching with systemd-resolved
Date: Wed, 12 Dec 2018 14:50:09 +0000
Message-ID: <51911.c446613829@nixpkgs.nixlore.dev>
In-Reply-To: <51911@nixpkgs.nixlore.dev>
References: <51911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51911#issuecomment-446613829
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is already supported.  You can add nss modules as you please by modifying the `nssModules` nixos option. For examples `sssd` is loaded when `sssd` is enabled.
