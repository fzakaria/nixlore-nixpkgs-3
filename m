From: "camtauxe" <camtauxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel can't find ar
Date: Fri, 13 Jan 2023 19:34:08 +0000
Message-ID: <38471.c1382305121@nixpkgs.nixlore.dev>
In-Reply-To: <38471@nixpkgs.nixlore.dev>
References: <38471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38471#issuecomment-1382305121
X-GitHub-Login: camtauxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still encountering this issue with Bazel v5.4.0. Adding `bintools` or `binutils` to `buildInputs` or `defaultShellUtils` did not help. I think this issue needs to be re-opened.
