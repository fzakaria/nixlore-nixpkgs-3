From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 09:25:49 +0000
Message-ID: <61312.r256752430@nixpkgs.nixlore.dev>
In-Reply-To: <61312@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#pullrequestreview-256752430
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very neat! Thank you very much, @Yarny0, for your efforts! I still have some requests, but the overall architecture is very much in the right spirit, now. :)

Regarding your last remark: This difference was, that you wanted to put a, probably broken, symlink into the nix store. This is something, `sshd` doesn't do.
