From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi controller: mongod crashes immediately (Raspberry Pi; aarch64)
Date: Sun, 01 Aug 2021 11:09:42 +0000
Message-ID: <75133.c890498750@nixpkgs.nixlore.dev>
In-Reply-To: <75133@nixpkgs.nixlore.dev>
References: <75133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75133#issuecomment-890498750
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue with mongodb on aarch64 (not raspberry pi specifically) and was using the pinned version for a while (thanks!). I've now removed the pin and it seems to be working ok without (I'm currently on unstable 9a3f4867099bc868b77817c272dce9f39f808376), so I assume this issue can be closed?
