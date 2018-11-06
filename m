From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 18.09: backport nix 2.1.1 -> 2.1.2 -> 2.1.3
Date: Tue, 06 Nov 2018 11:27:44 +0000
Message-ID: <49820.c436221011@nixpkgs.nixlore.dev>
In-Reply-To: <49820@nixpkgs.nixlore.dev>
References: <49820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49820#issuecomment-436221011
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last time I tried bumping Nix on my system, I had problems with nix-plugins. It would build fine, but it'd fail to link as a `--plugin-files` at runtime. Is there a test in nixpkgs we can have ofborg run?
