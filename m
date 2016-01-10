From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vnstat wants to access files in `/var/lib`
Date: Sun, 10 Jan 2016 12:46:55 +0000
Message-ID: <5807.c170342282@nixpkgs.nixlore.dev>
In-Reply-To: <5807@nixpkgs.nixlore.dev>
References: <5807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5807#issuecomment-170342282
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no bug in nixpkgs. The directory `/var/lib/vnstat` is created by `vnstatd` (the vnstat daemon).
