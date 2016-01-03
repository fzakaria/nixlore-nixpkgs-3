From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldr: init at 1.0
Date: Sun, 03 Jan 2016 22:36:16 +0000
Message-ID: <12118.c168548640@nixpkgs.nixlore.dev>
In-Reply-To: <12118@nixpkgs.nixlore.dev>
References: <12118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12118#issuecomment-168548640
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`priority` isn't needed.

I tend to be very conservative about `platforms` and only set it to `linux` that I can test myself. For non-essential packages that's usually fine, those wanting other platforms can quickly test & add them.
