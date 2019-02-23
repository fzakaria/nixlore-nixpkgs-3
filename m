From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code is broken after an update
Date: Sat, 23 Feb 2019 21:05:42 +0000
Message-ID: <56236.c466695060@nixpkgs.nixlore.dev>
In-Reply-To: <56236@nixpkgs.nixlore.dev>
References: <56236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56236#issuecomment-466695060
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my local nixpkgs and on rev `2a81eceeba6`, the output produced by `nix build nixpkgs.vscode` works fine.

What's the output of `code --verbose --log trace`?
