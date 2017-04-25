From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Tue, 25 Apr 2017 00:10:27 +0000
Message-ID: <25075.c296855443@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-296855443
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So X is segfaulting. Can you try with the modesetting X driver instead of nouveau (ref item 1)?
