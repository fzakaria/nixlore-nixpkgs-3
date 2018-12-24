From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks1: drop lvm2 support, fix build
Date: Mon, 24 Dec 2018 02:57:02 +0000
Message-ID: <52746.c449679543@nixpkgs.nixlore.dev>
In-Reply-To: <52746@nixpkgs.nixlore.dev>
References: <52746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52746#issuecomment-449679543
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not entirely sure, fedora is carrying it, arch got it in community. `udisks-glue` depends on it, but it looks like it should be usable with udisks2 too.
