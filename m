From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make wrapGAppsHook & co. idempotent
Date: Thu, 14 Mar 2019 18:38:49 +0000
Message-ID: <57638.c473006070@nixpkgs.nixlore.dev>
In-Reply-To: <57638@nixpkgs.nixlore.dev>
References: <57638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57638#issuecomment-473006070
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some unique functionality to `addToSearchPath` would be pretty easy. Any good reason not to solve it there?

https://github.com/NixOS/nixpkgs/blob/9034847242eaa034ffa26ef1f75ae25458899c3d/pkgs/stdenv/generic/setup.sh#L187
