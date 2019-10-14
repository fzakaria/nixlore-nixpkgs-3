From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monosat: Fix Linux build
Date: Mon, 14 Oct 2019 21:50:40 +0000
Message-ID: <63827.c541942526@nixpkgs.nixlore.dev>
In-Reply-To: <63827@nixpkgs.nixlore.dev>
References: <63827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63827#issuecomment-541942526
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [diff](https://github.com/sambayless/monosat/compare/2deeadeff214e975c9f7508bc8a24fa05a1a0c32..60528a380a2fd17e84d04e86f14b2349e8f9fa51) looks, umm... Huge? You should upgrade it to the beta release
* https://github.com/sambayless/monosat/releases/tag/1.8.0

have that in your commit message
```
monosat: $old_version -> $new_version
```

and apply that patch on top of it.

As you're the only (and new) maintainer of this I'm fine deferring to you as to what's acceptable.
Currently it's broken so it doesn't matter greatly.

Though I will mention, the preferred practice would be to make a derivative of the patch upstream to apply to this version... but as stated :smile:
