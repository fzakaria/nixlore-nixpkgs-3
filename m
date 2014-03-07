From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added jitsi
Date: Fri, 07 Mar 2014 09:27:45 +0000
Message-ID: <1889.c36980474@nixpkgs.nixlore.dev>
In-Reply-To: <1889@nixpkgs.nixlore.dev>
References: <1889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1889#issuecomment-36980474
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `jitsi` gives me this error

> jitsi: line 22: exec: java: not found

Presumably the startup script should be patched to hard-code the path to `java`?

Also, please add yourself to `lib/maintainers.nix` and `meta.maintainers` if you plan to maintain `jitsi`

Thanks!
