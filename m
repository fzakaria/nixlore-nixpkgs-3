From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load configuration files from global sysconfdir /etc
Date: Mon, 09 Jan 2017 07:11:59 +0000
Message-ID: <21648.c271222194@nixpkgs.nixlore.dev>
In-Reply-To: <21648@nixpkgs.nixlore.dev>
References: <21648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21648#issuecomment-271222194
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try to use nox-review to build all dependent packages. This failed on my virtual machine with 16 GB diskspace. I think you need much more space to test the huge amount of packages with openldap as dependencies.
`nix-shell -p nox --run "nox-review pr 21648"`

Nevertheless I think your PR is ok.
