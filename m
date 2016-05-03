From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unarj probably vulnerable to buffer overflows, directory traversal
Date: Tue, 03 May 2016 14:29:03 +0000
Message-ID: <7332.c216546570@nixpkgs.nixlore.dev>
In-Reply-To: <7332@nixpkgs.nixlore.dev>
References: <7332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7332#issuecomment-216546570
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[On @joachifm's reference:]

unarj 2.65 is still only from 2002 (2.63a was from 2000), so I imagine it quite likely to be vulnerable out of the box. I'll look for and add any relevant patches.
