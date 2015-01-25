From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 14:03:13 +0000
Message-ID: <5949.c71374336@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71374336
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Also, please check against staging, as perhaps `CC=gcc` will be enough (as opposed to `CC=cc`)
