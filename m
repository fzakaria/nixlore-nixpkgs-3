From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `mutt` causes `texlive-bin`, `systemd` (and others) to be build
Date: Mon, 18 Sep 2017 09:56:22 +0000
Message-ID: <29368.c330175026@nixpkgs.nixlore.dev>
In-Reply-To: <29368@nixpkgs.nixlore.dev>
References: <29368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29368#issuecomment-330175026
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<strike>Apparently, `gtk-doc` depending on `dblatex` is new in 17.09. I would be in favour of reverting that in the interesting of fighting dependency bloat.</strike>

Actually it's caused by 93d80f19515867e3b215262532deb621e234c483, which made `p11_kit` depend on `gtk-doc`.
