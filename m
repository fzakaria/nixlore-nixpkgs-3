From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Musl dynamic linked binary use glibc dynamic linker (not musl)
Date: Mon, 11 Dec 2017 09:26:53 +0000
Message-ID: <25178.c350668007@nixpkgs.nixlore.dev>
In-Reply-To: <25178@nixpkgs.nixlore.dev>
References: <25178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25178#issuecomment-350668007
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right. I misread that. I'd just add a `targetPlatform.libc == "musl"` to the chain.
