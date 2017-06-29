From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix systemd resolved nsswitch loading and clearly state NSS module's dependency on nscd
Date: Thu, 29 Jun 2017 14:46:49 +0000
Message-ID: <26967.c311989613@nixpkgs.nixlore.dev>
In-Reply-To: <26967@nixpkgs.nixlore.dev>
References: <26967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26967#issuecomment-311989613
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `resolved` / `networkd` is enabled, you can test this with `ping gateway`, which is a synthesized dns entry from `resolved`. Won't work currently, but after applying this patch.
