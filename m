From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org is down
Date: Sat, 16 Sep 2017 06:04:23 +0000
Message-ID: <29389.c329948606@nixpkgs.nixlore.dev>
In-Reply-To: <29389@nixpkgs.nixlore.dev>
References: <29389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29389#issuecomment-329948606
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some final conclusion on how to serve cache over IPFS? I've seen lots of discussion and didn't find a concrete proposal that is being implemented.

In my head it can be implemented as simple IPFS "directory" with pretty much same structure as being served through HTTP now.

Can you share current stats of the cache like overall size, number of files in it, average number of requests and network load?
