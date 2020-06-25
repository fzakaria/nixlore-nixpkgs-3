From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform now always uses nix bundled providers
Date: Thu, 25 Jun 2020 14:35:22 +0000
Message-ID: <87884.c649589418@nixpkgs.nixlore.dev>
In-Reply-To: <87884@nixpkgs.nixlore.dev>
References: <87884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87884#issuecomment-649589418
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more testing the core of the issue seems to be `terragrunt` using `terraform.full`, not sure why it was working and then not...

Might be worth having an easy way to use non-full `terraform` with `terragrunt`
