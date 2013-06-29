From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: update to version 7.31.0
Date: Sat, 29 Jun 2013 09:06:35 +0000
Message-ID: <678.c20226834@nixpkgs.nixlore.dev>
In-Reply-To: <678@nixpkgs.nixlore.dev>
References: <678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/678#issuecomment-20226834
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux I build libunique fine. OpenJDK complains about too many levels of symbolic links when linking to libstdc++. I'm not sure how updating curl could cause this, though.
