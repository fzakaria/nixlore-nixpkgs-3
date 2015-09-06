From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm: warnings on startup, missing dependencies, thumbnails don't work
Date: Sun, 06 Sep 2015 16:55:44 +0000
Message-ID: <9678.c138099913@nixpkgs.nixlore.dev>
In-Reply-To: <9678@nixpkgs.nixlore.dev>
References: <9678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9678#issuecomment-138099913
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks relevant to 

```
** (.spacefm-wrapped:14409): WARNING **: No root settings found in /etc/spacefm/  Setting a root editor in Preferences should remove this warning on startup.   Otherwise commands run as root may present a security risk.
```

 https://github.com/IgnorantGuru/spacefm/issues/577
