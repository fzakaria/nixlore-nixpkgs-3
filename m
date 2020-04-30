From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Migrate some go builds from buildGoPackage to buildGoModule
Date: Thu, 30 Apr 2020 05:54:25 +0000
Message-ID: <86282.c621628160@nixpkgs.nixlore.dev>
In-Reply-To: <86282@nixpkgs.nixlore.dev>
References: <86282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86282#issuecomment-621628160
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also add an option to ignore `modSha256` in case we want to build solely from `vendor/` for `buildGoModule`.  Than I don't see any reason in this case why we would not want to use `buildGoModule`.
