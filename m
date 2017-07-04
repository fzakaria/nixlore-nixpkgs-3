From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive broken because mirrors are down
Date: Tue, 04 Jul 2017 21:26:58 +0000
Message-ID: <24683.c312957437@nixpkgs.nixlore.dev>
In-Reply-To: <24683@nixpkgs.nixlore.dev>
References: <24683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24683#issuecomment-312957437
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you can easily override this currently. The simple way would be to edit nixpkgs... I think we could use fetchurl with mirrors to provide backup using my mirror. If somebody could implement a PR that'd be nice.

@volth As far as I understand, hashes depends on the store path, so that feature would not work for many sudo-less installations. I'm not saying that it isn't worth having working though.
