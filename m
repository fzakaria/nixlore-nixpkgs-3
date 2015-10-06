From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Tue, 06 Oct 2015 08:09:51 +0000
Message-ID: <10197.c145777269@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145777269
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@polynomial the correct way to pass arguments to another module is not to pass them. That's functional approach. Think declarative: define your own options like any other module does.
