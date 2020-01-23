From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualization/amazon-init: log multiple nix channels, fix nix path.
Date: Thu, 23 Jan 2020 00:02:40 +0000
Message-ID: <76585.c577443661@nixpkgs.nixlore.dev>
In-Reply-To: <76585@nixpkgs.nixlore.dev>
References: <76585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76585#issuecomment-577443661
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think having git available in these images would be useful, especially since "cloud-init" based provisioning is likely to need to fetch more expressions. Thanks for the PR.
