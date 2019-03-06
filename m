From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: don't set dontPatchELF
Date: Wed, 06 Mar 2019 10:23:44 +0000
Message-ID: <55566.c470053296@nixpkgs.nixlore.dev>
In-Reply-To: <55566@nixpkgs.nixlore.dev>
References: <55566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55566#issuecomment-470053296
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I get the exact opposite. Zoom was working before, now I get:
```
/nix/store/c7az0vsj7a36jdcpzp0v9b0fbmr9vw2z-zoom-us-2.7.162522.0121/share/zoom-us/zoom: No such file or directory
```

I'm on `1233c8d9e9bc463899ed6a8cf0232e6bf36475ee` from `nixos-unstable`.

It would be great to have some kind of executable tests integrated here. Does anyone know if there is any simple command to check the `zoom-us` executable from the command line?
