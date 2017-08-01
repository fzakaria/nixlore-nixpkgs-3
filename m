From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Tue, 01 Aug 2017 23:01:49 +0000
Message-ID: <26113.c319520951@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-319520951
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar thanks for this, I've been running your branch for a while now and this command produces no output:

```
% journalctl -b 0 | grep -i gsettings; echo $?
1 
```

On top of that, it resolves a bunch of other issues I've had with Gnome on the unstable branch for the last few months (keyboard/libinput/libinput settings are respected).
