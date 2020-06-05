From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-1-init.sh/luksroot.nix: LUKS-encrypted LVM-LVs not working (LUKS on top of LVM)
Date: Fri, 05 Jun 2020 12:32:44 +0000
Message-ID: <24289.c639453594@nixpkgs.nixlore.dev>
In-Reply-To: <24289@nixpkgs.nixlore.dev>
References: <24289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24289#issuecomment-639453594
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC shortly after creating this issue I dropped that setup and encrypted the whole VG (instead of only certain LVs) which worked without any issues.

I'll close this issue because I don't know if this problem still exists and I don't have time (/ enough interest) to do something about it (sorry).
(But I can re-open it if someone is willing to work on it.)
