From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nest-asyncio: build without tests
Date: Tue, 21 Jan 2020 23:39:18 +0000
Message-ID: <78214.c576938224@nixpkgs.nixlore.dev>
In-Reply-To: <78214@nixpkgs.nixlore.dev>
References: <78214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78214#issuecomment-576938224
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> improvement, LGTM. Although true unit tests would be better

@jonringer agreed, but as stated in comments there's no [releases/tags](https://github.com/erdewit/nest_asyncio/tags). So I think it's an OK compromise for how little it's used in-tree, vs effort of hand-selecting the proper commit that works.
cc @erdewit
