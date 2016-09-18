From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcaca built with only BMP support?
Date: Sun, 18 Sep 2016 12:35:00 +0000
Message-ID: <18683.c247845193@nixpkgs.nixlore.dev>
In-Reply-To: <18683@nixpkgs.nixlore.dev>
References: <18683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18683#issuecomment-247845193
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I reverted the change in `master` as it causes quite a big rebuild (thanks to `gstreamer`). It's in `staging` now and will hit `master` at some point. Feel free to reopen the issue until it's in `master`.
