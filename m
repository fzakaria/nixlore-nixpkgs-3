From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: Update to 0.13.2. Update legacy version to 0.12.25
Date: Wed, 25 May 2016 13:14:22 +0000
Message-ID: <15674.c221571901@nixpkgs.nixlore.dev>
In-Reply-To: <15674@nixpkgs.nixlore.dev>
References: <15674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15674#issuecomment-221571901
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm grasping at straws as much as you are here, but every error there relates to finding the go-metrics source and this one is what seems suspect to me:

```
/nix/store/b7373bfmsvkjkd7z953ygq6gq9x53kkl-go-1.5.3/share/go/src/github.com/rcrowley/go-metrics (from $GOROOT)
```

That appears to be the path to the rcrowley/go-metrics package, so why would it not find the source in there? What do you see in that directory?

Also thanks for the labels @joachifm :)
