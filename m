From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhparams module: initialize
Date: Sat, 11 Feb 2017 22:43:11 +0000
Message-ID: <22634.c279181182@nixpkgs.nixlore.dev>
In-Reply-To: <22634@nixpkgs.nixlore.dev>
References: <22634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22634#issuecomment-279181182
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar: That's completely true, your old PR cut down to the bare minimum (DH params don't actually need to be hidden from anyone in any threat model that I know of, and the main issue with your PR was that it was too long, as far as I read it) is most likely a better option than this one. I can also rewrite this PR as a couple of systemd services, as it also handles cleanup of removed dhparams, as you want. (I wouldn't want to "steal" the systemd service idea from you.) How do you feel about taking this forwards?
