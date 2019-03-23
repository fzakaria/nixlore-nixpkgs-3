From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: init at 0.0.3
Date: Sat, 23 Mar 2019 17:55:43 +0000
Message-ID: <56867.c475890913@nixpkgs.nixlore.dev>
In-Reply-To: <56867@nixpkgs.nixlore.dev>
References: <56867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56867#issuecomment-475890913
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva everything worked great with the switch to `buildGoModule`. I rebased and pushed those changes, so this should be ready for re-review. There was also a new bazelisk release ~10 days ago, so now this is initializing the package at the latest upstream version.
