From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package name normalization
Date: Mon, 28 May 2018 17:21:06 +0000
Message-ID: <41007.c392573802@nixpkgs.nixlore.dev>
In-Reply-To: <41007@nixpkgs.nixlore.dev>
References: <41007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41007#issuecomment-392573802
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Not exactly but you can use this to find packages with incorrect versioning:

https://gist.github.com/matthewbauer/e21eb80b695c2b52b502b7c66c216ae3

It will list all packages with names that are not parsable by parseDrvName.
