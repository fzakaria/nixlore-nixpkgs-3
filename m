From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox and Linux Kernel can't compile with ccache
Date: Fri, 13 Jan 2023 23:45:21 +0000
Message-ID: <73029.c1382588795@nixpkgs.nixlore.dev>
In-Reply-To: <73029@nixpkgs.nixlore.dev>
References: <73029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73029#issuecomment-1382588795
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to run into this same issue with cross compiling for armv6l and armv7l but with nodejs. The missing header error is from v8 being used in nodejs.
