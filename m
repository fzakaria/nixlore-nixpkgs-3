From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Mon, 19 Aug 2019 18:26:56 +0000
Message-ID: <12757.c522698360@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-522698360
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch No, this has not been fixed.

On a clean install with Gnome 3 enabled, this can be reproduced with:

```
nix-env -iA gimp
```

After installing, one has to log out of the desktop and log back in.

This is using a Gnome-Wayland session, btw.
