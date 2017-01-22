From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Sun, 22 Jan 2017 16:58:44 +0000
Message-ID: <21801.c274343075@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-274343075
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny actually `buildRustPackage` supports git and the package is also pinned to a revision, but it seems that cargo tries to update the pre-fetched git repository. I hope I can fix this with this behavior of cargo with this commit: https://github.com/NixOS/nixpkgs/pull/22021
