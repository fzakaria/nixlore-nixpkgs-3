From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm-7.0.1 build fails: undefined reference to `__divmoddi4'
Date: Sat, 22 Feb 2020 14:25:07 +0000
Message-ID: <56457.c589960927@nixpkgs.nixlore.dev>
In-Reply-To: <56457@nixpkgs.nixlore.dev>
References: <56457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56457#issuecomment-589960927
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be breaking `hardware.opengl.driSupport32Bit`...
