From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mba6x_bl: init at 2016-02-12
Date: Sun, 06 Mar 2016 20:31:15 +0000
Message-ID: <13688.c192983403@nixpkgs.nixlore.dev>
In-Reply-To: <13688@nixpkgs.nixlore.dev>
References: <13688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13688#issuecomment-192983403
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or a more general hardware support and fixing scheme:

`hardware.support.macbookAir6x` # enables macbook air 6,x related drivers/fixs
`hardware.support.dellXY`
`hardware.support.hpXY`
