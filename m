From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python{2,3}.pkgs.gobject3 with GTK3 - not found?
Date: Sat, 28 Apr 2018 04:49:46 +0000
Message-ID: <39637.c385140313@nixpkgs.nixlore.dev>
In-Reply-To: <39637@nixpkgs.nixlore.dev>
References: <39637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39637#issuecomment-385140313
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually,

```
$ nix-shell -p 'python3.pkgs.matplotlib.override { enableGtk3 = true; }'
```

Seems to work. Why doesn't my first method?
