From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate-config.pl does not work well with boot.kernelPatches.extraConfig
Date: Tue, 27 Aug 2019 22:20:42 +0000
Message-ID: <59914.c525505672@nixpkgs.nixlore.dev>
In-Reply-To: <59914@nixpkgs.nixlore.dev>
References: <59914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59914#issuecomment-525505672
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's related, but I'm experiencing similar issues, albeit when overriding a musnix kernel (4.19.31) with `structuredExtraOptions`.

I'm trying to enable `TRANSPARENT_HUGEPAGES`, and the option never even appears in the list of questions.

The other options on the Memory Management page appear like they should.
I checked the kernel source that is being used and the option does seem to exist 😕
