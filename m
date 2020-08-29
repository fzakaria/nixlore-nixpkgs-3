From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Sat, 29 Aug 2020 18:26:28 +0000
Message-ID: <11864.c683326173@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-683326173
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint @lihop, I think we should move forward with some contributions to nixpkgs to make the audit package and module work out of the box. Starting with the binary patch here: https://github.com/NixOS/nixpkgs/pull/96626

Will later on contribute a configuration which should work with NixOS.
