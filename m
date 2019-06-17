From: "damianbaar" <damianbaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading EC2 from 18.09 to 19.03 fails
Date: Mon, 17 Jun 2019 12:27:16 +0000
Message-ID: <62824.c502661729@nixpkgs.nixlore.dev>
In-Reply-To: <62824@nixpkgs.nixlore.dev>
References: <62824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62824#issuecomment-502661729
X-GitHub-Login: damianbaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens to me only on `c5` instances of `ec2`, but for `t2.micro` or `t2.xlarge` seems to work well. Your workaround works for me as well 👍 but not sure how to do that declaratively within `configuration.nix`
