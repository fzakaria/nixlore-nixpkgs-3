From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.10.3 -> 5.10.4
Date: Wed, 02 Aug 2017 14:36:52 +0000
Message-ID: <27491.c319692147@nixpkgs.nixlore.dev>
In-Reply-To: <27491@nixpkgs.nixlore.dev>
References: <27491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27491#issuecomment-319692147
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin That breakage is unrelated to the upgrade of plasma, it's a breakage of buildenv.
I have submitted a PR with a fix earlier today: https://github.com/NixOS/nixpkgs/pull/27859
