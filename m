From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clblas is not buildable
Date: Fri, 29 Mar 2019 12:52:23 +0000
Message-ID: <58427.c477986528@nixpkgs.nixlore.dev>
In-Reply-To: <58427@nixpkgs.nixlore.dev>
References: <58427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58427#issuecomment-477986528
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It broke with the update of gmock 1.8.0 -> 1.8.1:
https://hydra.nixos.org/api/scmdiff?rev1=0a308534615dc3cbb37f3c9400323a9089083343&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&rev2=a83d61b70864e7b539e129faa8842113b5a55716&branch=&type=git
