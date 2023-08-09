From: "demsking" <demsking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Wed, 09 Aug 2023 06:28:06 +0000
Message-ID: <36759.c1670746711@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-1670746711
X-GitHub-Login: demsking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @colinramsay turning your config into a flake, I am able to build template project - but when running it I get blank window and this warning:
> 
> ```
> ** (experiments:78658): WARNING **: 13:17:01.479: Failed to start Flutter renderer: No available configurations for the given pixel format
> ```

@colinramsay  I have the same issue on Ubuntu 23.04 with Nix 2.15.0

```sh
flutter run --device-id linux --hot --debug
Launching lib/main.dart on Linux in debug mode...
Building Linux application...                                   

(oremi:994249): Gtk-WARNING **: 08:24:02.827: Locale not supported by C library.
        Using the fallback 'C' locale.

** (oremi:994249): WARNING **: 08:24:02.927: Failed to start Flutter renderer: No available configurations for the given pixel format
```

Is there a way to fix this?
