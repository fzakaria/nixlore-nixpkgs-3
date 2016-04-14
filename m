From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 16:39:28 +0000
Message-ID: <14695.c210040267@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-210040267
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah! `makeLibraryPath` looks like a good solution. I'll try porting `google-chrome` over to it.
