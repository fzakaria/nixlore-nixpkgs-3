From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Wed, 30 Sep 2020 18:54:39 +0000
Message-ID: <86730.c701579385@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-701579385
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to fix this issue since the variable is called `TZDIR`.
I just checked in my session and 
```
printenv TZDIR 
/etc/zoneinfo
```

and I have the experimental feature on the wayland session.

I'm also considering, maybe it just isn't working and that's why I can't reproduce it?
Does anyone remember how to check the capabilities?
