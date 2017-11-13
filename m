From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gixy: init at 0.1.8
Date: Mon, 13 Nov 2017 09:35:16 +0000
Message-ID: <31574.c343862726@nixpkgs.nixlore.dev>
In-Reply-To: <31574@nixpkgs.nixlore.dev>
References: <31574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31574#issuecomment-343862726
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that `gixy` does not belong in `pythonPackages` since it's a cli-tool. 
It should probably be in `tools/admin`.
