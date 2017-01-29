From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add callCabal2Nix to haskell packages
Date: Sun, 29 Jan 2017 19:26:38 +0000
Message-ID: <22191.c275939169@nixpkgs.nixlore.dev>
In-Reply-To: <22191@nixpkgs.nixlore.dev>
References: <22191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22191#issuecomment-275939169
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I think you're right. I could copy `hackage2nix` and get rid of the dependency on Hackage, or I could refactor it to support both use cases. Do you have a preference?
