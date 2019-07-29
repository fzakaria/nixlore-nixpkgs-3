From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 1.3.2 -> 1.4.4
Date: Mon, 29 Jul 2019 08:05:31 +0000
Message-ID: <63658.c515889459@nixpkgs.nixlore.dev>
In-Reply-To: <63658@nixpkgs.nixlore.dev>
References: <63658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63658#issuecomment-515889459
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh, yeah rather problematic 
> 
> I'm not sure why they need to configuration option for paths to executables, but maybe like a build flag would help downstreams.

I already implemented a path discovery feature for executables in CRI-O, so let's see if we can put it into libpod as well. :)
