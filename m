From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.3.1 -> 1.3.2
Date: Tue, 05 May 2020 07:02:32 +0000
Message-ID: <86857.c623888384@nixpkgs.nixlore.dev>
In-Reply-To: <86857@nixpkgs.nixlore.dev>
References: <86857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86857#issuecomment-623888384
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, some parts of the `preConfigure` are not needed since:

https://github.com/HandBrake/HandBrake/issues/2690

https://github.com/HandBrake/HandBrake/pull/2712
