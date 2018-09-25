From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: 0.1.2307 -> 0.1.2569
Date: Tue, 25 Sep 2018 16:42:57 +0000
Message-ID: <47347.c424416800@nixpkgs.nixlore.dev>
In-Reply-To: <47347@nixpkgs.nixlore.dev>
References: <47347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47347#issuecomment-424416800
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 

Currently nixpkgs-update has any package that contains `buildGoPackage` [blacklisted](https://github.com/ryantm/nixpkgs-update/blob/master/src/Blacklist.hs#L96), because they usually have a separate dependency lock file that has to be updated in sync and nixpkgs-update doesn't know how to do that currently.

I don't think you need to worry about keeping up with them, just updating it every few months or whenever you need a new version is great!
