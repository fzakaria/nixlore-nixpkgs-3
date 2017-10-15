From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/luksroot.nix: fallback to interactive password entry when no keyfile found
Date: Sun, 15 Oct 2017 12:01:57 +0000
Message-ID: <30416.c336706972@nixpkgs.nixlore.dev>
In-Reply-To: <30416@nixpkgs.nixlore.dev>
References: <30416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30416#issuecomment-336706972
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar not sure I understand your point about retries. The main problem is that if the luks device is not so important, and that the key goes missing, the system can't boot unattended anymore.
That the user can ^C is (from that point of view) irrelevant.
By the way, if a key is missing with the current bahavior for a "non-essential" drive, what happens ?
