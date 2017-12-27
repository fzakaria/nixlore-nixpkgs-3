From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Avoid patchShebangs in the darwin build
Date: Wed, 27 Dec 2017 08:31:11 +0000
Message-ID: <33084.c354075385@nixpkgs.nixlore.dev>
In-Reply-To: <33084@nixpkgs.nixlore.dev>
References: <33084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33084#issuecomment-354075385
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd indeed, "works on my machine" syndrome.

Maybe it's because I did try from my mac?

```
$ nix-build -A libvirt --argstr system x86_64-linux
/nix/store/gs6lz3bm9lh62jlkqf89nr7fx322y0nh-libvirt-3.10.0
```

I'll give it a try in a NixOS VM.
