From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing defaultGateway does not apply on `switch`
Date: Tue, 13 Oct 2015 05:43:32 +0000
Message-ID: <10344.c147610528@nixpkgs.nixlore.dev>
In-Reply-To: <10344@nixpkgs.nixlore.dev>
References: <10344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10344#issuecomment-147610528
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's at least related on a conceptual level. They have different activation scripts, but those scripts seem not very well integrated. Unfortunately my kung fu isn't strong enough yet: neither my systemd knowledge nor the intentions of the activation scripts are clear to me to make a fix.
