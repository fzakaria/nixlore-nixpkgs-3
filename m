From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Mon, 05 Oct 2015 17:04:54 +0000
Message-ID: <10197.c145600006@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145600006
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polynomial that's because you are using the raw nix `import`, doing raw attrset merging, instead of using the nixos `imports`. You are doing it functional instead of declarative, and nixos module system won't help you in any way.
