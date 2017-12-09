From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our current (after-staging-merge) lacks CC environment variable for the gcc variety
Date: Sat, 09 Dec 2017 16:26:45 +0000
Message-ID: <4997.c350485166@nixpkgs.nixlore.dev>
In-Reply-To: <4997@nixpkgs.nixlore.dev>
References: <4997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4997#issuecomment-350485166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Globin confuses me a bit.  I get this as it should be, I believe:
```
$ nix-shell -p --pure --run 'echo $CC'
gcc
```

I had tried it on the nixpkgs commits printed by nix-info above, too.
