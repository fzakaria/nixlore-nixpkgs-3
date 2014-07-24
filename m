From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use XQuartz on Darwin
Date: Thu, 24 Jul 2014 17:52:38 +0000
Message-ID: <3101.c50053439@nixpkgs.nixlore.dev>
In-Reply-To: <3101@nixpkgs.nixlore.dev>
References: <3101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3101#issuecomment-50053439
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat 

> I think it might be best to create a separate darwin-only jobset for this on Hydra, so at least builds are tested and binaries provided for potential testers, before actually merging.

That sounds like an excellent approach. If we can get a jobset configured, I'd be more than happy to tackle any failures. Thanks again for diving into this, I know it's a non-trivial PR to wade through.
