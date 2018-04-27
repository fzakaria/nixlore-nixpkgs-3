From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: skia patch appears to be still needed with 66 on aarch64
Date: Fri, 27 Apr 2018 23:59:34 +0000
Message-ID: <39633.c385121903@nixpkgs.nixlore.dev>
In-Reply-To: <39633@nixpkgs.nixlore.dev>
References: <39633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39633#issuecomment-385121903
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39633&attempt_id=f44cef81-87e0-4383-8a17-e5398e97cd2c)

Attempted: chromium

Partial log (click to expand)
```
these paths will be fetched (68.28 MiB download, 312.32 MiB unpacked):
  /nix/store/3rsbdgsndcww95h4hvyfy3vjsrm8hfzz-chromium-66.0.3359.117
  /nix/store/k9sbl01hrphk2lrhflk7llgl409pcg1l-chromium-66.0.3359.117-sandbox
  /nix/store/ka8zpz9siqbxgyx63iqz6g2klznap9wz-chromium-66.0.3359.117-sandbox
  /nix/store/z3yj08fj0w4kw2qmgy52mbfp5s6mvcba-chromium-66.0.3359.117
copying path '/nix/store/3rsbdgsndcww95h4hvyfy3vjsrm8hfzz-chromium-66.0.3359.117' from 'https://cache.nixos.org'...
copying path '/nix/store/k9sbl01hrphk2lrhflk7llgl409pcg1l-chromium-66.0.3359.117-sandbox' from 'https://cache.nixos.org'...
copying path '/nix/store/ka8zpz9siqbxgyx63iqz6g2klznap9wz-chromium-66.0.3359.117-sandbox' from 'https://cache.nixos.org'...
copying path '/nix/store/z3yj08fj0w4kw2qmgy52mbfp5s6mvcba-chromium-66.0.3359.117' from 'https://cache.nixos.org'...
/nix/store/z3yj08fj0w4kw2qmgy52mbfp5s6mvcba-chromium-66.0.3359.117
```
