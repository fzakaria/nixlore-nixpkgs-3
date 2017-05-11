From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig-penultimate: fix zenhei font priority
Date: Thu, 11 May 2017 23:47:02 +0000
Message-ID: <25720.c300946219@nixpkgs.nixlore.dev>
In-Reply-To: <25720@nixpkgs.nixlore.dev>
References: <25720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25720#issuecomment-300946219
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be fixed upstream, but for a quick fix I thought that fixing directly in nixpkgs was a quickest path than PR upstream -> waiting it be merged -> waiting a new release -> update the package.
https://github.com/bohoomil/fontconfig-ultimate/issues/173 is sitting for about one year and nobody seem to care much.

Anyway, I just noticed that you were penultimate owner, so that should speed things up :)
Should I make a PR there?
