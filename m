From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker basics don't work on 17.09
Date: Wed, 14 Feb 2018 22:52:10 +0000
Message-ID: <34978.c365771808@nixpkgs.nixlore.dev>
In-Reply-To: <34978@nixpkgs.nixlore.dev>
References: <34978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34978#issuecomment-365771808
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we see your entire configuration.nix?

The correct flag to set should be `virtualisation.docker.enable = true;`, but possibly that was different on 17.09. Try it, though?
