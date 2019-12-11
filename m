From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Draft] teams: init at 1.2.00.32451
Date: Wed, 11 Dec 2019 20:17:24 +0000
Message-ID: <75525.c564714629@nixpkgs.nixlore.dev>
In-Reply-To: <75525@nixpkgs.nixlore.dev>
References: <75525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75525#issuecomment-564714629
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I have been trying to package teams this morning, and I ended up in the same situation. (Same output in the strace). I've later found #75505 and after fixing it (commented it there), it started to work. I'm not really sure why it works with this one, though.

EDIT : I do not think it is related to pulseaudio, I compared the strace with one with the ArchLinux AUR, and it was the same output on the puleaudio part.
