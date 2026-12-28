From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-secure: init at 0.2.1
Date: Mon, 28 Dec 2026 08:23:27 +0000
Message-ID: <605708.rc5071793112@nixpkgs.nixlore.dev>
In-Reply-To: <605708.rc5063540106@nixpkgs.nixlore.dev>
References: <605708@nixpkgs.nixlore.dev> <605708.rc5063540106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605708#discussion_r5071793112
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-secure/package.nix b/pkgs/by-name/wa/way-secure/package.nix

Thanks for the suggestion! I added it. I tested it as follows:
- Downgraded to 0.2.0, setting all the hashes to that version, and built successfully
- Ran `nix-shell maintainers/scripts/update.nix --argstr package way-secure`. It updated to 0.2.1 correctly.
So, as far as I can say, it works now.
