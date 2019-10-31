From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: add section on submitting security fixes
Date: Thu, 31 Oct 2019 17:30:43 +0000
Message-ID: <72290.c548485502@nixpkgs.nixlore.dev>
In-Reply-To: <72290@nixpkgs.nixlore.dev>
References: <72290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72290#issuecomment-548485502
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another open question: 
- [ ] how to name a single patch fixing multiple CVEs ? [[A](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/audiofile/default.nix#L48)] or [[B](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/t1lib/default.nix#L14)] or [[C](https://github.com/NixOS/nixpkgs/blob/62fbcea807032df1b8ae4861c8904e760db6fbe5/pkgs/development/libraries/wavpack/default.nix#L24)]
