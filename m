From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix proxychains ld flags
Date: Wed, 16 Nov 2016 00:26:39 +0000
Message-ID: <20355.c260814944@nixpkgs.nixlore.dev>
In-Reply-To: <20355@nixpkgs.nixlore.dev>
References: <20355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20355#issuecomment-260814944
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roxma I'd leave the version number as-is since this fix just adds a linker flag. 

I also agree with @joachifm to keep patches out of nixpkgs if they can be pulled online. You can do this with `fetchpatch` - see 4e59b1a for an example.
