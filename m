From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelstone-han: 12.1.7 -> 13.0.3
Date: Sun, 09 Feb 2020 23:38:15 +0000
Message-ID: <79665.c583908141@nixpkgs.nixlore.dev>
In-Reply-To: <79665@nixpkgs.nixlore.dev>
References: <79665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79665#issuecomment-583908141
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Is there any way to get the `fetchzip` download cached by Hydra, at least, so that the package doesn't break when the font is updated upstream?)

Edit: Oh, I guess that would just be removing the `hydraPlatforms = [];`. I presume it's there for a reason, though, but I'm not sure what; [the license](https://ftp.gnu.org/non-gnu/chinese-fonts-truetype/LICENSE) appears to permit free redistribution. @volth?
