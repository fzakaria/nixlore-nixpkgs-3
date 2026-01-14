From: "jammus" <jammus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting containers is broken
Date: Wed, 14 Jan 2026 15:24:19 +0000
Message-ID: <43652.c3750080251@nixpkgs.nixlore.dev>
In-Reply-To: <43652@nixpkgs.nixlore.dev>
References: <43652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43652#issuecomment-3750080251
X-GitHub-Login: jammus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting the same pattern as @Lindenk and trying to avoid the reboot. I saw the nixos-container root-login process was still running, killed that, and was able to restart the container (not tried to recreate yet, so maybe coincidence)
