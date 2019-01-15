From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: fix musl build
Date: Tue, 15 Jan 2019 09:24:38 +0000
Message-ID: <53364.c454322870@nixpkgs.nixlore.dev>
In-Reply-To: <53364@nixpkgs.nixlore.dev>
References: <53364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53364#issuecomment-454322870
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The (exact same) patch can be downloaded from a previous git revision like this: (Note `?id=` in the URL)

```nix
fetchpatch {
  name = "boehm-gc-7.6.0-sys_select.patch";
  url = "https://gitweb.gentoo.org/proj/musl.git/plain/dev-libs/boehm-gc/files/boehm-gc-7.6.0-sys_select.patch?id=85b6a600996bdd71162b357e9ba93d8559342432";
  sha256 = "1gydwlklvci30f5dpp5ccw2p2qpph5y41r55wx9idamjlq66fbb3";
}
```

Should we do this instead?
