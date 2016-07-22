From: "wmapp" <wmapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] sct: Updated sha256 in default.nix
Date: Fri, 22 Jul 2016 00:46:34 +0000
Message-ID: <17163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17163
X-GitHub-Login: wmapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I found that the utility 'sct' was unable to install due to a changed checksum.
My guess is that programmer cleaned up the code or something like that which caused a change in checksum. 
###### Things done

The sha256 sum was updated from the following
1bivy0sl5v1jsq4jbq6p9hplz6cvw4nx9rc96p2kxsg506rqllc5
to the newer value
0dda697ec3f4129d793f8896743d82be09934883f5aeda05c4a2193d7ab3c305.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17163
base-commit: 659a3bc89bb4b54b9a47c5a0a241ed2835c35c6b
