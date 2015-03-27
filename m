From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Fix Darwin build
Date: Fri, 27 Mar 2015 19:26:45 +0000
Message-ID: <7023.c87065389@nixpkgs.nixlore.dev>
In-Reply-To: <7023@nixpkgs.nixlore.dev>
References: <7023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7023#issuecomment-87065389
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just ensure that `.isClang` and `.isGNU` is always defined (at least on the common `cc` values)? The error-handling feels kinda janky.
