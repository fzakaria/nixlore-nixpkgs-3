From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: fix buildGoModule packages on darwin
Date: Mon, 23 Mar 2020 15:35:04 +0000
Message-ID: <83099.c602678451@nixpkgs.nixlore.dev>
In-Reply-To: <83099@nixpkgs.nixlore.dev>
References: <83099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83099#issuecomment-602678451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `depsTargetTargetPropagated` to do this if you like.

> On the other hand they are now included explicitly which may also be an advantage.

Is this a dependency of the go standard library, or a more optional go library?
