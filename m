From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform out of date
Date: Sun, 03 Mar 2019 06:07:26 +0000
Message-ID: <56762.c468992547@nixpkgs.nixlore.dev>
In-Reply-To: <56762@nixpkgs.nixlore.dev>
References: <56762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56762#issuecomment-468992547
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was already updated [on master](https://github.com/NixOS/nixpkgs/blob/16c74f7eea1f17aad67d8b023e98709c56a72ae4/pkgs/applications/networking/cluster/terraform/default.nix#L91) in fb66e2d7926eae8765b3dbbf11b385112174198b. Try running `nix-channel --update` to update your channels.
