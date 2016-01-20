From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Dwarf Fortress updates
Date: Wed, 20 Jan 2016 10:05:48 +0000
Message-ID: <12339.c173152638@nixpkgs.nixlore.dev>
In-Reply-To: <12339@nixpkgs.nixlore.dev>
References: <12339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12339#issuecomment-173152638
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check this out, you can now use it like this:

```
dwarf-fortress.override {
  enableDFHack = true;
  theme = dwarf-fortress-packages.phoebus-theme;
}
```

EDIT: it defaults to `null` now, so `dwarf-fortress` would get you the classic text-based version.
