From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: fix buildGoModule packages on darwin
Date: Mon, 23 Mar 2020 16:08:36 +0000
Message-ID: <83099.c602698734@nixpkgs.nixlore.dev>
In-Reply-To: <83099@nixpkgs.nixlore.dev>
References: <83099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83099#issuecomment-602698734
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, unless there is an upstream way for go packages to declare they only will use parts of the standard library, I'd think the `depsTargetTargetPropagated` way is better.
