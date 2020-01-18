From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polkit popup appears after adjusting brightness in xfce
Date: Sat, 18 Jan 2020 14:09:20 +0000
Message-ID: <77485.c575901504@nixpkgs.nixlore.dev>
In-Reply-To: <77485@nixpkgs.nixlore.dev>
References: <77485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77485#issuecomment-575901504
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A reboot will fix this issue, but it shouldn't happen in the first place.
I've looked at `share/polkit-1/actions/org.xfce.power.policy` and it's the same issue we had with g-s-d.
