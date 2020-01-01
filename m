From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-my-aws: init at 20200111
Date: Wed, 01 Jan 2020 19:58:18 +0000
Message-ID: <76793.c570079249@nixpkgs.nixlore.dev>
In-Reply-To: <76793@nixpkgs.nixlore.dev>
References: <76793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76793#issuecomment-570079249
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP: home-manager approach: https://github.com/tomberek/home-manager/blob/bash-my-aws/init/modules/programs/bash-my-aws.nix

That allows us to remove the entire postFixup phase. But that has less compatibility with non-HomeManager users.
