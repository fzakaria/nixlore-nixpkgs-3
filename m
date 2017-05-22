From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Mon, 22 May 2017 19:39:36 +0000
Message-ID: <25976.c303199425@nixpkgs.nixlore.dev>
In-Reply-To: <25976@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#issuecomment-303199425
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Is there a good writeup on the ```host```/```build```/```target``` split? Is this a Nixpkgs specific construct or is it something for cross compilation in general? The main issue for me is what is the actual difference between ```host``` and ```build```? ```target``` seems pretty self explanatory I think.
