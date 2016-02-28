From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Document stdlib
Date: Sun, 28 Feb 2016 15:45:04 +0000
Message-ID: <13546.c189893074@nixpkgs.nixlore.dev>
In-Reply-To: <13546@nixpkgs.nixlore.dev>
References: <13546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13546#issuecomment-189893074
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be consistent, please follow the established format in `attrsets.nix`, e.g.

```
  /* Collect each attribute named `attr' from a list of attribute
     sets.  Sets that don't contain the named attribute are ignored.

     Example:
       catAttrs "a" [{a = 1;} {b = 0;} {a = 2;}]
       => [1 2]
  */
```
