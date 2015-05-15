From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freerdpUnstable build error
Date: Fri, 15 May 2015 19:27:16 +0000
Message-ID: <7841.c102500538@nixpkgs.nixlore.dev>
In-Reply-To: <7841@nixpkgs.nixlore.dev>
References: <7841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7841#issuecomment-102500538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No gstreamer is passed to the package, and it never mattered in succeeding builds http://hydra.nixos.org/build/22026054/log/raw.
