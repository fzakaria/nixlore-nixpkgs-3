From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrtools: 3.02a06 -> 3.01
Date: Mon, 19 Mar 2018 16:05:00 +0000
Message-ID: <36966.c374266624@nixpkgs.nixlore.dev>
In-Reply-To: <36966@nixpkgs.nixlore.dev>
References: <36966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36966#issuecomment-374266624
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blacklisted in https://github.com/ryantm/nix-update/commit/23ecf1eebf8ce264e8a8c97defdcf3355cbaf1d6 I believe the problem is my scripts for getting information from Repology are to simplistic. They looking for the "newest" release. Repology doesn't consider alpha versions to be the newest.
