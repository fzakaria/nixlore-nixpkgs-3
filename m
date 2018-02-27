From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Solving #30396
Date: Tue, 27 Feb 2018 20:55:41 +0000
Message-ID: <35896.c369022772@nixpkgs.nixlore.dev>
In-Reply-To: <35896@nixpkgs.nixlore.dev>
References: <35896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35896#issuecomment-369022772
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular `.desktop` file runs `emacseditor`, which is a little shellscript to start `emacsclient`. `emacseditor` is only generated when `services.emacs` is enabled. How would you like to deal with this?
