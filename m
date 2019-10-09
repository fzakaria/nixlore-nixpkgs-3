From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Wed, 09 Oct 2019 12:15:19 +0000
Message-ID: <70548.c539974126@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-539974126
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. In some sense this could be an issue with NixOS kernel. AFAIK every distribution has its own kernel variant. Is there any distribution that uses vanilla kernel? Different versions, different patches, even different compiler versions. And vanilla kernel has its own set of bugs, of course, which might have some unofficial patches somewhere.

And don't forget about different configs. There are plenty alternatives to choose from and some may be more buggy than others.
