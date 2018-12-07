From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: fix cross make-fonts-cache & make-fonts-config
Date: Fri, 07 Dec 2018 12:21:14 +0000
Message-ID: <51601.c445216688@nixpkgs.nixlore.dev>
In-Reply-To: <51601@nixpkgs.nixlore.dev>
References: <51601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51601#issuecomment-445216688
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel does the `fontconfig` binary needs to be passed from the module at all?
Would it not be enough, if we set a version in the `default.nix` function?
