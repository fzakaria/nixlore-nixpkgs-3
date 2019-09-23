From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/fuse permissions are too restrictive
Date: Mon, 23 Sep 2019 08:47:15 +0000
Message-ID: <68792.c534010707@nixpkgs.nixlore.dev>
In-Reply-To: <68792@nixpkgs.nixlore.dev>
References: <68792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68792#issuecomment-534010707
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the permission is automatically set to 666 by udev rules when the fuse module is loaded.
