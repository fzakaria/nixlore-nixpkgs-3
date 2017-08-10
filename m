From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gnustep-make on osx 10.12
Date: Thu, 10 Aug 2017 18:09:15 +0000
Message-ID: <27946.c321630205@nixpkgs.nixlore.dev>
In-Reply-To: <27946@nixpkgs.nixlore.dev>
References: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946#issuecomment-321630205
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah same thing here:

```
Load command 7
          cmd LC_LOAD_DYLINKER
      cmdsize 40
         name /usr/lib/dyld/usr/lib/dyld (offset 12)
```

~Is /usr/lib/dyld/usr/lib/dyld just a default Apple has set (it's not available for me)?~

Nice that it's fixed though. Waiting on https://hydra.nixos.org/build/58425533 to confirm though. A little bit weird that aca5ba405e95d22a3934e03e947968866d23bdb6 is from a month ago though?
