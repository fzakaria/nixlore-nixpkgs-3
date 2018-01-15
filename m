From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup can't find crate "std"
Date: Mon, 15 Jan 2018 09:02:03 +0000
Message-ID: <25863.c357620708@nixpkgs.nixlore.dev>
In-Reply-To: <25863@nixpkgs.nixlore.dev>
References: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863#issuecomment-357620708
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that will be complicated on Nixos. The main problem is, that you would need to run `patchelf` manually on the downloaded toolchain. 
I'm currently updating `rustup` and will send a pull request in the next hour, I hope that fixes some of your problems.
