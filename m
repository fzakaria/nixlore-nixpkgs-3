From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-organise firefox
Date: Mon, 04 Jan 2016 12:38:10 +0000
Message-ID: <12065.c168668854@nixpkgs.nixlore.dev>
In-Reply-To: <12065@nixpkgs.nixlore.dev>
References: <12065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12065#issuecomment-168668854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another argument for this:

```
$ command-not-found firefox
The program ‘firefox’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.firefox
  nix-env -iA nixos.firefox-esr
```

(i.e. the hook only mentions the attributes with unwrapped FF which are those that almost noone wants.)
