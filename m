From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Tue, 10 Jul 2018 06:25:08 +0000
Message-ID: <42679.c403714265@nixpkgs.nixlore.dev>
In-Reply-To: <42679@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#issuecomment-403714265
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Mhh, is your main system on the 18.03 stable channel and have you build Rack against master? I could be related to https://github.com/NixOS/nixpkgs/pull/42679#issuecomment-400852126 in that case. What graphics driver are you using? With nvidia and intel I get errors related to OpenGL libs.

Can you please run Rack with `-d` and post the output?

Edit: It now even works on master on my 18.03 system... oO
