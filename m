From: "parthy" <parthy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cycle detected in Darwin->Linux cross GCC
Date: Mon, 25 May 2020 15:15:17 +0000
Message-ID: <88213.c633617663@nixpkgs.nixlore.dev>
In-Reply-To: <88213@nixpkgs.nixlore.dev>
References: <88213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88213#issuecomment-633617663
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reverting d9feea5 and then applying some adjustments to that portion, but I couldn't get it to work. I wanted to check if `patchelf` is actually called, and all I see is `/nix/store/9kha971vs7n8wdasbh84gr0z7j898l5v-builder.sh: line 244: type: patchelf: not found`.

I would love to help, because I also need this for cross-compiling, but I'm a bit lost. If there's anything I should try or test, let me know.
