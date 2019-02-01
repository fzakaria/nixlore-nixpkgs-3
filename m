From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wallabag: init
Date: Fri, 01 Feb 2019 14:02:22 +0000
Message-ID: <54863.c459731937@nixpkgs.nixlore.dev>
In-Reply-To: <54863@nixpkgs.nixlore.dev>
References: <54863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54863#issuecomment-459731937
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well spotted ! The assets get stored correctly under `$WALLABAG_DATA`, but the nginx config I wrote did not serve them correctly. That's now fixed, thanks.
