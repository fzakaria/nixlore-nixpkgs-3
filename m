From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live cd chrashes when trying to install NixOS (live dvd version nixos-graphical-13.10.35450.912f584-x86_64-linux)
Date: Sun, 24 Nov 2013 19:51:21 +0000
Message-ID: <1224.c29164115@nixpkgs.nixlore.dev>
In-Reply-To: <1224@nixpkgs.nixlore.dev>
References: <1224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1224#issuecomment-29164115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think FUSE is too blame.
I will look if boot-delay= xxx could resolve the culprit.

I suspect the nvidia driver because this afternoon there was more people with this problem and everyone had a nvidia card.
