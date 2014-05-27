From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable NFSv4.1, v4.2 clients and swap on NFS
Date: Tue, 27 May 2014 18:56:28 +0000
Message-ID: <2365.c44319524@nixpkgs.nixlore.dev>
In-Reply-To: <2365@nixpkgs.nixlore.dev>
References: <2365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2365#issuecomment-44319524
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NFS_V4_1 kernel config option is a bool (as opposed to tristate), so it only accepts "y" or "n".
