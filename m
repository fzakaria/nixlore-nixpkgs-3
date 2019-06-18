From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Merge pull request #63447 from jtojnar/sublime-cleanup
Date: Tue, 18 Jun 2019 22:07:44 +0000
Message-ID: <63447.c503330246@nixpkgs.nixlore.dev>
In-Reply-To: <63447@nixpkgs.nixlore.dev>
References: <63447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63447#issuecomment-503330246
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the binaries with `objdump` they appear to have switched from `posix_spawn` to `posix_spawnp` for all programs. I verified that pkexec works so this should be good to merge.
