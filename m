From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: allow executable background
Date: Sat, 10 Nov 2018 13:57:23 +0000
Message-ID: <49492.c437585648@nixpkgs.nixlore.dev>
In-Reply-To: <49492@nixpkgs.nixlore.dev>
References: <49492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49492#issuecomment-437585648
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh, the default display manager script definitely doesn't look like the right place to me to put wallpaper logic, use your window manager or something instead. And I'd also rather use a different file for this (e.g. `.background-image-exe`).
