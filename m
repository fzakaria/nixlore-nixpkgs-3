From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper around clang doesn't suppress default search paths
Date: Wed, 11 Feb 2015 17:17:04 +0000
Message-ID: <6164.c73921815@nixpkgs.nixlore.dev>
In-Reply-To: <6164@nixpkgs.nixlore.dev>
References: <6164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6164#issuecomment-73921815
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this for 3.5: https://github.com/NixOS/nixpkgs/commit/507d65d7d4f195ecd5b08ee5d24f6e96924f7b1c. Still need to do earlier versions, but the idea should be the same.
