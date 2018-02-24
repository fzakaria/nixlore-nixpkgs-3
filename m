From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: Unbreak initial database creation
Date: Sat, 24 Feb 2018 18:17:02 +0000
Message-ID: <35241.c368248079@nixpkgs.nixlore.dev>
In-Reply-To: <35241@nixpkgs.nixlore.dev>
References: <35241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35241#issuecomment-368248079
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don’t have any experience with mysql syntax, but if the test goes through, I’m all for it.

```
builder for '/nix/store/wm0nmz9xm47f5k215cy3c1crpih82gps-strace-4.21.drv' failed with exit code 1
```

It looks like `strace` is broken on master. :(
Edit: was, apparently.
