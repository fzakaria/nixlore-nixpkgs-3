From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: terraform-provider-aws 1.60.0
Date: Wed, 17 Apr 2019 18:46:02 +0000
Message-ID: <58364.c484214485@nixpkgs.nixlore.dev>
In-Reply-To: <58364@nixpkgs.nixlore.dev>
References: <58364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58364#issuecomment-484214485
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you set the value of version you want to in `provider.tf` in your project, when you run `terraform init` it will download that version into the local `.terraform` directory independent of the version that is supplied by NixOS. I think the versions provided in the store are useful as a default if you don't explicitly set the version number.
