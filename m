From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lspci: Unable to load libkmod resources: error -12
Date: Thu, 24 Nov 2016 15:32:41 +0000
Message-ID: <20683.c262801655@nixpkgs.nixlore.dev>
In-Reply-To: <20683@nixpkgs.nixlore.dev>
References: <20683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20683#issuecomment-262801655
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses hardcoded path `/lib/modules/...`
