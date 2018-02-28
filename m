From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer fails to build
Date: Wed, 28 Feb 2018 01:52:46 +0000
Message-ID: <35850.c369093242@nixpkgs.nixlore.dev>
In-Reply-To: <35850@nixpkgs.nixlore.dev>
References: <35850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35850#issuecomment-369093242
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this wants 32bit deps, and 32bit on NixOS has been deprecated.

The particular error does seem unexpected, though...
