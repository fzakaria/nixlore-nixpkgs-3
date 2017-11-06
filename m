From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Truecrypt(?) fails to build on nixos-unstable
Date: Mon, 06 Nov 2017 19:21:22 +0000
Message-ID: <29232.c342256405@nixpkgs.nixlore.dev>
In-Reply-To: <29232@nixpkgs.nixlore.dev>
References: <29232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29232#issuecomment-342256405
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to reproduce on nixos-17.09 but couldn't. And the derivation seems to build fine.
Do you still hit this?

But since the tool is not maintained anymore there _will_ be a day it won't build.
But the good news is we have `veracrypt` available already: it's a fork refreshed and maintained and it's fully compatible with 'legacy' truecrypt volumes.
