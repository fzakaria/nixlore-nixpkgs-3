From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add certificate package
Date: Mon, 24 Jun 2013 14:15:19 +0000
Message-ID: <659.c19909344@nixpkgs.nixlore.dev>
In-Reply-To: <659@nixpkgs.nixlore.dev>
References: <659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/659#issuecomment-19909344
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure postInstall is parenthesized well? I would think that function application has a higher precedence than the `or` operator.
