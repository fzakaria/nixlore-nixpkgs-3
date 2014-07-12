From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable NFSv4.1, v4.2 clients and swap on NFS
Date: Sat, 12 Jul 2014 16:18:49 +0000
Message-ID: <2365.c48816616@nixpkgs.nixlore.dev>
In-Reply-To: <2365@nixpkgs.nixlore.dev>
References: <2365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2365#issuecomment-48816616
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about "CONFIG_NFS_V4_2=y"? I see Ubuntu (14.04, linux 3.11) has that, along with CONFIG_NFS_SWAP=y and NFS_V4_1_IMPLEMENTATION_ID_DOMAIN="kernel.org".

(UPDATE: Fix Ubuntu version number.)
