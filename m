From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Factorio build isn't allowed with allowUnfree set.
Date: Thu, 02 Nov 2017 14:23:50 +0000
Message-ID: <30836.c341437122@nixpkgs.nixlore.dev>
In-Reply-To: <30836@nixpkgs.nixlore.dev>
References: <30836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30836#issuecomment-341437122
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I figured out this was because of the way I tried to reference it within one nix file which was imported into the file that defined the unfree config.
