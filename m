From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: introduce imap0, imap1
Date: Fri, 05 May 2017 22:35:36 +0000
Message-ID: <25543.c299591111@nixpkgs.nixlore.dev>
In-Reply-To: <25543@nixpkgs.nixlore.dev>
References: <25543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25543#issuecomment-299591111
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about maybe having `imapN n f xs`, but that’s probably a bad idea because that’s trivially just `n: f: imap0 (f n)` and complicates the function.
The original `imap` name is probably gone for good, because of the semantics change (without a type change). So yeah, +1 from me.
