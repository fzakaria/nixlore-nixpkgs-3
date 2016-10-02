From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv can't play video on darwin
Date: Sun, 02 Oct 2016 22:30:53 +0000
Message-ID: <19113.c251000748@nixpkgs.nixlore.dev>
In-Reply-To: <19113@nixpkgs.nixlore.dev>
References: <19113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19113#issuecomment-251000748
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently mpv only works with the xgl backend, so you need xquartz or any other xserver to get it working. To fix this properly, one needs to make the Cocoa backend to work. I made initial attempt at this in discussion of #17973 with no success yet.
