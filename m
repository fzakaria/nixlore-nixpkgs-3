From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: allow adding extra modules through environment
Date: Tue, 16 Dec 2014 16:43:42 +0000
Message-ID: <5358.c67189836@nixpkgs.nixlore.dev>
In-Reply-To: <5358@nixpkgs.nixlore.dev>
References: <5358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5358#issuecomment-67189836
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do this with your own configuration.nix, I don't think there's any need for this in nixos itself.
You can `imports = [ ./extra-module.nix realconfiguration.nix ];` in your configuration.nix . And in turn use whatever env var you want.
