From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Sun, 13 Mar 2016 15:44:45 +0000
Message-ID: <13890.c195981935@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-195981935
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp As an alternative, we can delay the call to `callPackage` to `__toString`, then the set is just the original arguments and can in fact be modified normally.
