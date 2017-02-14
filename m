From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.enable = true is underspecified
Date: Tue, 14 Feb 2017 13:14:18 +0000
Message-ID: <22734.c279703710@nixpkgs.nixlore.dev>
In-Reply-To: <22734@nixpkgs.nixlore.dev>
References: <22734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22734#issuecomment-279703710
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm The very fact that you have to say "As best I can understand" is exactly the problem. Implementation wise, I don't see why the sddm line should be there, which in turn should mean the specification should be changed (after which we can change the implementation).
