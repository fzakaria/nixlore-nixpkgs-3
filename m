From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A simple command to wrap any folder as a nix channel
Date: Sat, 16 Apr 2016 08:32:21 +0000
Message-ID: <14698.c210768791@nixpkgs.nixlore.dev>
In-Reply-To: <14698@nixpkgs.nixlore.dev>
References: <14698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14698#issuecomment-210768791
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea so I know about -f. Channels appear to be a moving target kind of
package set. Similar to rolling releases.
On 16/04/2016 6:30 PM, "joachifm" notifications@github.com wrote:

> Are you aware that nix-env -f accepts any URL pointing to a nixexprs
> archive? If you need to use different or additional binary caches, that is
> covered by nix.conf or options (depending on your setup). To me, channels
> appear to be all but obsolete. Then again, I have simple needs (I asked why
> you needed this out of curiousity, not to dismiss the issue, just to be
> clear).
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/14698#issuecomment-210768317
