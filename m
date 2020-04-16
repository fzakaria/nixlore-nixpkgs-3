From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Thu, 16 Apr 2020 10:28:24 +0000
Message-ID: <85334.c614561920@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#issuecomment-614561920
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I've come up with as things we still have to figure out before merging this:

- [ ] networkd does not support `networkctl reconfigure`, is that sufficient for config changes to networkd? When do we still have to restart it?
- [ ] how does the new homed work? Can/Should we disable it when we do not properly use it?
