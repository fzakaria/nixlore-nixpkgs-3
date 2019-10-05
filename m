From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos manpages contain stray (?) double underscore for some reason
Date: Sat, 05 Oct 2019 14:47:20 +0000
Message-ID: <70468.c538656180@nixpkgs.nixlore.dev>
In-Reply-To: <70468@nixpkgs.nixlore.dev>
References: <70468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70468#issuecomment-538656180
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW not just a rendering glitch AFAICT, snippet from inspecting raw manpage:

```
.SH "NAME"                                                                                                                            
configuration.nix
__ \- NixOS system configuration specification
.SH "DESCRIPTION"
.PP
```
