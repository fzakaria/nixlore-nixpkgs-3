From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCF fonts no longer selectable via lxappearance or via termite config
Date: Tue, 28 Mar 2017 19:29:45 +0000
Message-ID: <22607.c289878918@nixpkgs.nixlore.dev>
In-Reply-To: <22607@nixpkgs.nixlore.dev>
References: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607#issuecomment-289878918
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not quite the same issue. That's the issue I had on Arch, but on NixOS, I am not getting any results when running
`fc-list | grep -i terminus` or a similar command with the other problem font names. It is as if they aren't installed at all, despite being in my package list and working previously.
