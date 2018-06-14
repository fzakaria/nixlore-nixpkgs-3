From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mininet: init at 2.3.0d4
Date: Thu, 14 Jun 2018 14:27:03 +0000
Message-ID: <41261.c397315524@nixpkgs.nixlore.dev>
In-Reply-To: <41261@nixpkgs.nixlore.dev>
References: <41261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41261#issuecomment-397315524
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like to keep the python output separate from the mnexec output but made it mandatory (mininet is useless without it).
The module now also provides the "mn" binary (contrary to previous where you had to nix-shell into mininet-packge).
@nlewo what kind of error did you have ? when the kernel doesn't have the required CONFIG_, errors are difficult to spot. The PR doesn't work here either because of that I think (I will try on my other computer, which has the required kernel). This is one of my motivations for https://github.com/NixOS/nixpkgs/pull/41393
