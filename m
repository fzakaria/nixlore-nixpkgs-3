From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to add extra entries to systemd-boot
Date: Mon, 09 Jan 2017 11:36:40 +0000
Message-ID: <21534.c271264085@nixpkgs.nixlore.dev>
In-Reply-To: <21534@nixpkgs.nixlore.dev>
References: <21534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21534#issuecomment-271264085
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think NixOS leaves boot entries it didn't create itself alone. At least this is the case for me — my Debian boot entries appear in the NixOS-installed systemd-boot.

As the other OS isn't really part of NixOS's declarative configuration, I think it makes sense to leave it out.
