From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Obsolete pages on wiki
Date: Sun, 21 Feb 2016 19:40:38 +0000
Message-ID: <13180.c186896626@nixpkgs.nixlore.dev>
In-Reply-To: <13180@nixpkgs.nixlore.dev>
References: <13180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13180#issuecomment-186896626
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### 1. Rough ideas

do we have a branding page with all the logos ? Could be nice to add the laser cutting template but no biggie:

```
Laser cutting template, can be used with formulor.de, ponoko.com or on any laser cutter: [p2-nix-snowflake.svg](http://dodoburgers.com/nixos/p2-nix-snowflake.svg) Two sheets can be used, one with dark blue transparent acrylic and another with blue fluorescent acrylic. The parts can then be assembled using an an acrylic adhesive such as Acrifix 192.
```

#### 2. How to add files to the nix-store

I didn't know the file:// trick. Do we have material that covers playing with the store or is it just man pages ?

#### 3. Embedded NixOS

It's not very complete but it could be a starting point for someone who wants to tackle that ? Do we have other references to embedded doc ?

#### Others

Got an associated PR that imports some of the examples into our module doc. All the rest is good to go.

/cc @garbas
