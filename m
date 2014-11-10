From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Enable source patching, patch shebangs, patch versions, fix recursive dependencies runtime
Date: Mon, 10 Nov 2014 16:49:42 +0000
Message-ID: <4922.c62414126@nixpkgs.nixlore.dev>
In-Reply-To: <4922@nixpkgs.nixlore.dev>
References: <4922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4922#issuecomment-62414126
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's one more thing i'm unsure. If a source is a directory(if fetchgit is used), then sometimes you need run nodejs's post publish hooks(which get only run if source is a folder) and not repack the archive.
