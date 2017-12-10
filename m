From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: setuid wrappers don't work
Date: Sun, 10 Dec 2017 10:37:56 +0000
Message-ID: <32536.c350539097@nixpkgs.nixlore.dev>
In-Reply-To: <32536@nixpkgs.nixlore.dev>
References: <32536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32536#issuecomment-350539097
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be closer to the root cause:
> Aborting HTTP request because we received a response with a content-length over 64M and we are not streaming[2017-12-10 11:33:27] Error: Download of package (webkit_ubuntu12) failed after 0 bytes (200).
