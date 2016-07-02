From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] flashtool: 0.9.14.0 -> 0.9.22.3
Date: Sat, 02 Jul 2016 11:18:37 +0000
Message-ID: <16662.c230096984@nixpkgs.nixlore.dev>
In-Reply-To: <16662@nixpkgs.nixlore.dev>
References: <16662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16662#issuecomment-230096984
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some bugs:
- Flashtool only starts when called from directory 'result'
- phone (Xperia M4) does only report SN and reboot to fastboot from fastboot, everything else fails/doesn't work

@abbradar: I saw you had some PRs upstream, which look like you are interested in making Flashtool work nicely with NixOS. Maybe you have some hints or nix-expressions that could help?
