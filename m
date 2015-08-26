From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldoc: init at 1.9
Date: Wed, 26 Aug 2015 04:36:32 +0000
Message-ID: <9448.c134826314@nixpkgs.nixlore.dev>
In-Reply-To: <9448@nixpkgs.nixlore.dev>
References: <9448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9448#issuecomment-134826314
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to help from @benley this is now working by patching away the python code to detect libclang.so path and just hard coding the answer when we create the nix package.
