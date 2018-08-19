From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kalarm cannot play an mp3 file
Date: Sun, 19 Aug 2018 22:15:37 +0000
Message-ID: <43727.c414159782@nixpkgs.nixlore.dev>
In-Reply-To: <43727@nixpkgs.nixlore.dev>
References: <43727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43727#issuecomment-414159782
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The root cause of the problem here seems to be that Phonon applications do not work on NixOS, except under Plasma.
