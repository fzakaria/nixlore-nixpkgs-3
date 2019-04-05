From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: firefox/wrapper.nix: make firefox wrapper configurable by the user
Date: Fri, 05 Apr 2019 22:08:00 +0000
Message-ID: <57554.c480437450@nixpkgs.nixlore.dev>
In-Reply-To: <57554@nixpkgs.nixlore.dev>
References: <57554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57554#issuecomment-480437450
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So maybe if we could change firefox-unwrapped to not wrap the binary (e.g. move that code to the actual wrapper), this could be simplified a lot.
I don't know how to do that in detail though.
