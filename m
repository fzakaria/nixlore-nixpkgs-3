From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] mpd: 0.20.13 -> 0.21.16
Date: Fri, 29 Mar 2019 11:35:40 +0000
Message-ID: <57608.c477966685@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608#issuecomment-477966685
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an alternative `mpd-small` attribute for users who want to avoid xorg dependencies.
Closure sizes are:
```
mpd: 352.5M
mpd-small: 60.9M
```
