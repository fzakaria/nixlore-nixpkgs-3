From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcode-wrapper fails because of non-existing path
Date: Fri, 23 Sep 2016 19:16:07 +0000
Message-ID: <18389.c249279181@nixpkgs.nixlore.dev>
In-Reply-To: <18389@nixpkgs.nixlore.dev>
References: <18389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18389#issuecomment-249279181
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! This: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/mobile/xcodeenv/xcodewrapper.nix

It looks like it was updated in https://github.com/NixOS/nixpkgs/commit/b6d84748b913c9ffc9937ec64ca868cffa8797b4 to use the updated path to the simulator.
