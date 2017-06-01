From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore (darwin): 2.0.3 -> 2.1
Date: Thu, 01 Jun 2017 14:25:20 +0000
Message-ID: <26297.c305509397@nixpkgs.nixlore.dev>
In-Reply-To: <26297@nixpkgs.nixlore.dev>
References: <26297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26297#issuecomment-305509397
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq I'm fine with this but here's an alternative if you're looking for one: stick the components into a list and then use `concatStringsSep "."` to construct the version. If the patch version is there, you just get an extra element in the list.
