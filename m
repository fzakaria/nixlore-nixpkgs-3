From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsb-release: init at 1.4
Date: Sat, 23 Apr 2016 01:34:06 +0000
Message-ID: <14901.c213644435@nixpkgs.nixlore.dev>
In-Reply-To: <14901@nixpkgs.nixlore.dev>
References: <14901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14901#issuecomment-213644435
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was attracted by a thought "`lsb-release`? What? NixOS is not compliant by any means!" but the manual page explicitly has an example of what happens when distribution is _not_ LSB-compatible, so this utility is useful anyway. If I understand correctly, for this to work we would need to have `/etc/nixos-release` (but no `/etc/lsb-release`) with some constants defined. Seems OK to me (would simplify detection of us by various scripts, because `/etc/*-release` file is a _de facto_ standard).
