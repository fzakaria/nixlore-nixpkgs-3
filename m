From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lkl: 2017-10-18 -> 2017-11-10, make-disk-image: do not fake time for cptofs
Date: Sat, 11 Nov 2017 21:13:28 +0000
Message-ID: <31537.c343694598@nixpkgs.nixlore.dev>
In-Reply-To: <31537@nixpkgs.nixlore.dev>
References: <31537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31537#issuecomment-343694598
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a part of ec2 tests (`nix-build nixos/tests/ec2.nix`) pass, I'm seeing this failure both with the current master and with this PR: https://gist.github.com/orivej/64a9ad44da2140f10f8ef303b26e035a . It seems related to this comment: https://github.com/NixOS/nixpkgs/blob/1503409aac75ebae42ede986ff0ed964174f1236/nixos/tests/ec2.nix#L31-L34 Could you reproduce it and help with the fix?
