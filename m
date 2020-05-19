From: "phiresky" <phiresky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ripgrep-all: Doesn't explicitly reference dependencies such as zip/unzip and tesseract
Date: Tue, 19 May 2020 09:55:03 +0000
Message-ID: <75735.c630716436@nixpkgs.nixlore.dev>
In-Reply-To: <75735@nixpkgs.nixlore.dev>
References: <75735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75735#issuecomment-630716436
X-GitHub-Login: phiresky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do users of ripgrep-all expect all of its supported adapters to be available?

tesseract/imagemagick are not enabled by default since it is very slow and not useful most of the time. All the other deps are used by default.
