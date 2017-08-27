From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Sun, 27 Aug 2017 07:34:10 +0000
Message-ID: <28599.c325182252@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325182252
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add fonts in the `notion` module:

```nix
{
  fonts.fonts = [ pkgs.dejavu_fonts ]; # whatever font you need here.
}
```
