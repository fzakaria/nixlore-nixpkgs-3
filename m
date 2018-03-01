From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 07:42:11 +0000
Message-ID: <36142.c369503775@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369503775
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 the FS can be case-preserving, but not case-sensitive. For example, if you touch `TeXmacs.svg`, it stays `TeXmacs.svg` in a listing, but you can _also_ access it as `texmacs.svg` or `TeXmAcS.SvG`. Now, if you create, say, `./deepin/apps/48/TeXmacs.svg` and then also create `./deepin/apps/48/texmacs.svg` you will get one file instead of two.
