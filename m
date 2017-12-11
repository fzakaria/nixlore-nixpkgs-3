From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add SOPINE / PINE A64-LTS bootloader
Date: Mon, 11 Dec 2017 17:15:39 +0000
Message-ID: <32553.c350792161@nixpkgs.nixlore.dev>
In-Reply-To: <32553@nixpkgs.nixlore.dev>
References: <32553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32553#issuecomment-350792161
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how hard would it to have the U-Boot patch as something proper that could go upstream. If you just copy `sun50i-a64-sopine-baseboard.dts` and it's dependent `#include`s say from the latest -rc kernel, does it still work?
