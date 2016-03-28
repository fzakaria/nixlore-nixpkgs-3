From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bower2nix 2.1.0 -> 3.0.1
Date: Mon, 28 Mar 2016 07:31:57 +0000
Message-ID: <14243.c202282244@nixpkgs.nixlore.dev>
In-Reply-To: <14243@nixpkgs.nixlore.dev>
References: <14243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14243#issuecomment-202282244
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @shlevy I didn't notice that it was possible to override attributes of node packages. I have updated the patch so that bower2nix is a normal node package again.

As far as I can tell, there is no way to regenerate `node-packages-generated.nix`. So the changes to this file were "semi-automated".
