From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 06 Nov 2017 12:11:28 +0000
Message-ID: <9250.c342130699@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-342130699
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new and re-based version of NixUP arrived!

It would be great if you could review and test the changes!

Special attention should go into reviewing:
- nixos-rebuild.sh (verify to have no effect on NixOS)
- switch-to-configuration.pl (verify to have no effect on NixOS)
- resource-manager.c (security review as resource-manager runs with setuid=0)

Many thanks in advance!
