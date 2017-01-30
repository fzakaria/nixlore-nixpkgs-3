From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmutils-opt: init at v1.0
Date: Mon, 30 Jan 2017 20:47:58 +0000
Message-ID: <22281.c276185607@nixpkgs.nixlore.dev>
In-Reply-To: <22281@nixpkgs.nixlore.dev>
References: <22281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22281#issuecomment-276185607
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay! Thank you for your contribution and welcome to nixpkgs! :tada:

You could check your package builds before pushing changes. This could have saved us three review rounds. :smiley: 

Run the following command from the root of nixpkgs:
```sh
nix-build -A wmutils-opt
```
