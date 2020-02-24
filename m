From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: add a debug-output to a few packages
Date: Mon, 24 Feb 2020 02:14:36 +0000
Message-ID: <80751.c590146817@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751#issuecomment-590146817
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were [concerns](https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-246314513) about this taking too much space in binary cache so for now we have only added it to libraries whose rebuild would be too much effort for user, not leaf packages.
