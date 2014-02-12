From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkmanager fails to start on boot
Date: Wed, 12 Feb 2014 11:03:53 +0000
Message-ID: <1720.c34858625@nixpkgs.nixlore.dev>
In-Reply-To: <1720@nixpkgs.nixlore.dev>
References: <1720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1720#issuecomment-34858625
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try reverting line in https://github.com/NixOS/nixpkgs/commit/b17edbac57919117475525cdc7fb9301224c0263#diff-7486899622933139ed04330cdf8be940L180 ?
