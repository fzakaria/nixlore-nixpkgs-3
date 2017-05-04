From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Thu, 04 May 2017 18:35:11 +0000
Message-ID: <25470.c299271912@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299271912
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some breakage on master due to a `pbr` update. Most of the fallout has been fixed but in between a channel update occurred. The package does build on master at 5db271c99a3313d36d72e008ad5db1335024de5e so I am closing this. The fixes should be available on the unstable channel hopefully in a matter of hours or days.
