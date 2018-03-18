From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Sun, 18 Mar 2018 17:12:43 +0000
Message-ID: <32553.c374017697@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-374017697
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing. Applied to master now.

> I don't see any need for split bin/itb files, though I don't know if there are any needs.

Yeah, I haven't ever needed them myself, but I haven't ever used the various other methods like DFU / sunxi-tool / NAND so I don't know what those need. But they can be always added later.
