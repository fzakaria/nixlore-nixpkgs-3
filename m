From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update fontconfig and freetype
Date: Fri, 16 Mar 2018 00:15:25 +0000
Message-ID: <36371.c373563094@nixpkgs.nixlore.dev>
In-Reply-To: <36371@nixpkgs.nixlore.dev>
References: <36371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36371#issuecomment-373563094
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth From reading https://www.freetype.org/patents.html and `ft_option.h` the patch for subpixel rendering is still applicable -- what am I missing?

We'd probably want to use those patches in Chromium too, yeah (but that's out of scope of this patchset).
