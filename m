From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable NFSv4.1, v4.2 clients and swap on NFS
Date: Mon, 14 Jul 2014 13:15:02 +0000
Message-ID: <2365.c48897857@nixpkgs.nixlore.dev>
In-Reply-To: <2365@nixpkgs.nixlore.dev>
References: <2365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2365#issuecomment-48897857
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I am fine with that.

I will submit an updated pull request which also adds CONFIG_NFS_V4_2=y and CONFIG_NFS_SWAP=y, but unless someone objects, I won't add NFS_V4_1_IMPLEMENTATION_ID_DOMAIN="kernel.org" because that's already the default.
