From: "woopla" <woopla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Thu, 10 Oct 2019 17:06:18 +0000
Message-ID: <70856.c540681407@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-540681407
X-GitHub-Login: woopla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was actually going to open an issue for the very same problem. I'm trying to deploy on RHEL6, with a non-standard location on NFS (_enterprise_, mmmkay? 😺 )

I'm also able to build everything up to that point, so it's not the build environment per se. I tried both the `nixpkgs-unstable` channel and the 19.03 pre-packaged archive, it stops at the exact same package, `glibc-iconv-2.27`, with the exact same error message. My `4hi2rfdj4vz8kdxak76bj8rihb403z5c-glibc-iconv-2.27.drv` file looks very similar to @siscia's
