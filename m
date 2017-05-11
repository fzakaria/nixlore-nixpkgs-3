From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] salt: Add minion service module
Date: Thu, 11 May 2017 05:40:26 +0000
Message-ID: <25696.c300687734@nixpkgs.nixlore.dev>
In-Reply-To: <25696@nixpkgs.nixlore.dev>
References: <25696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25696#issuecomment-300687734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minion starts, but it seem like it wants to know its master:

```
[ERROR   ] DNS lookup or connection check of 'salt' failed.
[ERROR   ] Master hostname: 'salt' not found or not responsive. Retrying in 30 seconds
```

I suppose this would be usually configured in `/var/lib/salt/minion.d/*.conf` or `/etc/hosts`?
