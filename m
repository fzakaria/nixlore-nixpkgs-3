From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Mon, 16 Nov 2015 12:22:07 +0000
Message-ID: <8126.c157011760@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126#issuecomment-157011760
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It definitely seems worth fixing if it breaks for people, but I'd also probably amend the surrounding code to not be conditional on `hostname == ""`, which I believe almost never happens in practice.
