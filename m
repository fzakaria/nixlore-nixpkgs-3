From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A simple command to wrap any folder as a nix channel
Date: Sat, 16 Apr 2016 08:30:29 +0000
Message-ID: <14698.c210768317@nixpkgs.nixlore.dev>
In-Reply-To: <14698@nixpkgs.nixlore.dev>
References: <14698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14698#issuecomment-210768317
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you aware that `nix-env -f` accepts any URL pointing to a nixexprs archive? If you need to use different or additional binary caches, that is covered by nix.conf or options (depending on your setup). To me, channels appear to be all but obsolete. Then again, I have simple needs (I asked why you needed this out of curiousity, not to dismiss the issue, just to be clear).
