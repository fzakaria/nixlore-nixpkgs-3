From: "janaakhterov" <janaakhterov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Fri, 24 May 2019 05:00:16 +0000
Message-ID: <61724.c495472735@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-495472735
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexrice That worked! Where'd you learn about overlays? I read the manual start to finish several times and never found anything related to that. Still though, no idea why `--arg` isn't working. Nix just seems to be ignoring it completely.
@JonnyHaystack Here is the output I got after I creating the `polybar.nix` file. https://pastebin.com/nkwzLRmP
