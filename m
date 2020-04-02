From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bump terraform providers
Date: Thu, 02 Apr 2020 16:32:02 +0000
Message-ID: <83279.c607953724@nixpkgs.nixlore.dev>
In-Reply-To: <83279@nixpkgs.nixlore.dev>
References: <83279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83279#issuecomment-607953724
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sent PRs to all of the providers that were renamed:

 - https://github.com/hashicorp/terraform-provider-archive/pull/67
 - https://github.com/hashicorp/terraform-provider-dns/pull/101
 - https://github.com/hashicorp/terraform-provider-external/pull/41
 - https://github.com/hashicorp/terraform-provider-http/pull/40
 - https://github.com/hashicorp/terraform-provider-local/pull/40
 - https://github.com/hashicorp/terraform-provider-null/pull/43
 - https://github.com/hashicorp/terraform-provider-random/pull/107
 - https://github.com/hashicorp/terraform-provider-template/pull/79
 - https://github.com/hashicorp/terraform-provider-tls/pull/71

and added workarounds in `special-providers` for the time being.

I disabled the broken terraform providers
 - terraform-providers/terraform-provider-circonus
 - terraform-providers/terraform-provider-vmc

Apart from that, I could build `terraform-full` and `terraform_0_11-full`.
