From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual contains obsolete ACME instructions
Date: Mon, 09 Jan 2017 17:03:19 +0000
Message-ID: <20698.c271341648@nixpkgs.nixlore.dev>
In-Reply-To: <20698@nixpkgs.nixlore.dev>
References: <20698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20698#issuecomment-271341648
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renewals should be fine. It seems if you change other things like addtional domains it seems to break although I never observed this myself: https://github.com/NixOS/nixpkgs/issues/20947.

Plan is to fix/check this before 17.03 and update the docs accordingly.
