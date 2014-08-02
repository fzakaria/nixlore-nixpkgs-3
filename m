From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable NetworkManager on the graphical, live installation image
Date: Sat, 02 Aug 2014 10:39:36 +0000
Message-ID: <3433.c50959713@nixpkgs.nixlore.dev>
In-Reply-To: <3433@nixpkgs.nixlore.dev>
References: <3433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3433#issuecomment-50959713
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yes, in graphical ISO it makes sense to have it (by default).

Personally, I'd make it the default in installations as well if one only specifies `networking.wireless.enable = true;` (although mostly I don't use it myself). For me it would be clear, except that such a change would break compatibility with older configs by that (but it would be solved by one-line changes, so IMHO passable on master/unstable).
