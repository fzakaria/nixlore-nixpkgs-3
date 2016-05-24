From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/build-vms.nix: respect path to access pkgs
Date: Tue, 24 May 2016 15:03:20 +0000
Message-ID: <15659.c221300275@nixpkgs.nixlore.dev>
In-Reply-To: <15659@nixpkgs.nixlore.dev>
References: <15659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15659#issuecomment-221300275
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srp there is modularity, but not the solution you're seeking for. You should be able to override also vmTools. What exactly are you overriding?
