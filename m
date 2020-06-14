From: "antonsmetanin" <antonsmetanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Sun, 14 Jun 2020 08:05:14 +0000
Message-ID: <86639.c643733481@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643733481
X-GitHub-Login: antonsmetanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the problem is in this line:
https://github.com/NixOS/nixpkgs/blob/cdfb8286d93a073fba893a2b187ecfcb89888092/pkgs/development/tools/unity3d/default.nix#L66

The regular expression does not match for some reason.
