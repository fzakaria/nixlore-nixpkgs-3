From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: init at 10.0.1
Date: Thu, 20 Sep 2018 04:44:37 +0000
Message-ID: <46924.c423038417@nixpkgs.nixlore.dev>
In-Reply-To: <46924@nixpkgs.nixlore.dev>
References: <46924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46924#issuecomment-423038417
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note, in general, right now `azcopy` is probably taken to mean the .NET Core release, but it looks like Azure is moving to the Golang version in the future. Plus it's easier to package for now. The binary built by the repo for this package is `azure-storage-azcopy`, hence why I've named it such here.)
