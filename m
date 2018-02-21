From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Wed, 21 Feb 2018 16:35:10 +0000
Message-ID: <26296.c367386822@nixpkgs.nixlore.dev>
In-Reply-To: <26296@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#issuecomment-367386822
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah when trying to use this service I get:

```
Feb 21 10:27:16 Morbo systemd[1]: Starting autorandr execution hook...
Feb 21 10:27:16 Morbo autorandr[26523]: /bin/sh: xrandr: command not found
Feb 21 10:27:16 Morbo autorandr[26523]: Failed to run xrandr (line 439)
Feb 21 10:27:16 Morbo autorandr[26523]: Running autorandr as grahamc for display :0
```

any ideas on what is up?
