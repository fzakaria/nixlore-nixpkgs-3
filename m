From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MongoDB service: switch configuration format to YAML
Date: Wed, 14 Sep 2016 19:57:16 +0000
Message-ID: <18574.c247134477@nixpkgs.nixlore.dev>
In-Reply-To: <18574@nixpkgs.nixlore.dev>
References: <18574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18574#issuecomment-247134477
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only packages for which I needed mongodb 2.x were unifi and mfi, and since those provide their own config files when invoking mongodb, these changes shouldn't break anything.
