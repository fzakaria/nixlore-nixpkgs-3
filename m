From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Fri, 21 Dec 2018 08:13:13 +0000
Message-ID: <52597.c449303479@nixpkgs.nixlore.dev>
In-Reply-To: <52597@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-449303479
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've been seeing this as well, but on my x86_64 32-core builder, and the workaround I've been using is build this specifically on my laptop. Haven't investigated but I believe it started happening after the recent upgrade.  Anyway just a +1 and to offer evidence may not be arch specific.
