From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seahorse: require gnome3.dconf
Date: Tue, 12 Jun 2018 14:11:53 +0000
Message-ID: <41887.c396603993@nixpkgs.nixlore.dev>
In-Reply-To: <41887@nixpkgs.nixlore.dev>
References: <41887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41887#issuecomment-396603993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always though having a wrapper adding dconf as a module is enough.

```
GIO_EXTRA_MODULES='/nix/store/7vqsjsmkm0gi2xksa9jq1xy22540dx47-dconf-0.28.0-lib/lib/gio/modules
```

Now it seems that the dbus service is required too.
That would affect many other gnome applications too.
