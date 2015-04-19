From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: Fix capitalization of systemd unit keys
Date: Sun, 19 Apr 2015 11:36:00 +0000
Message-ID: <7461.c94268283@nixpkgs.nixlore.dev>
In-Reply-To: <7461@nixpkgs.nixlore.dev>
References: <7461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7461#issuecomment-94268283
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I guess I turned it into

```
# Uncomment this if too many problems occur:
# Type = "forking";
```

in my head? General systemd attitude is _don't repeat the defaults_, but I admit it's no big deal either way.
