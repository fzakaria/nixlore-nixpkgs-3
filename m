From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Journey to the Center of Hawkthorne (Game)
Date: Sun, 31 Aug 2014 11:47:16 +0000
Message-ID: <3887.c53985397@nixpkgs.nixlore.dev>
In-Reply-To: <3887@nixpkgs.nixlore.dev>
References: <3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3887#issuecomment-53985397
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build and run fine.

There is

```
make flags: SHELL=/nix/store/q5wfq0i6w4p6a7155p4hia6p3n8rk7aq-bash-4.2-p47/bin/bash    
/nix/store/q5wfq0i6w4p6a7155p4hia6p3n8rk7aq-bash-4.2-p47/bin/bash: which: command not found
```

During build but nothing that stops it.

I'd be happy to merge if you work out the comments on the commit itself.

![hawkthorne](http://fuuzetsu.co.uk/images/1409485507.png)
