From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyre: 0.0.20 -> 0.0.22
Date: Sun, 31 Mar 2019 17:43:26 +0000
Message-ID: <58618.c478362283@nixpkgs.nixlore.dev>
In-Reply-To: <58618@nixpkgs.nixlore.dev>
References: <58618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58618#issuecomment-478362283
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
11 package failed to build:
ocamlPackages.camlpdf ocamlPackages.cohttp ocamlPackages.cohttp-lwt ocamlPackages.cohttp-lwt-unix ocamlPackages.cpdf ocamlPackages.git-http ocamlPackages.git-unix ocamlPackages.monotoneViz ocamlPackages.piqi ocamlPackages.piqi-ocaml ocamlPackages.unison
```

Not all of those are related to `B64` errors but most are. To avoid an update-fest I think I need to introduce 2 versions (2 and 3) of the base64 package.
