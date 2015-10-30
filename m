From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Fri, 30 Oct 2015 15:01:07 +0000
Message-ID: <9250.c152548785@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-152548785
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer the configuration files to live in `~/.nixpkgs` by default. There's too many bloody dot.something files/dirs already, and I don't think there's a compelling technical reason to create yet another one for this application when Nix already introduced such a name.
