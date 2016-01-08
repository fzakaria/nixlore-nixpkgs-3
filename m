From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Quite a few packages have unnecessarily large runtime closures due to persisted build config
Date: Fri, 08 Jan 2016 13:39:32 +0000
Message-ID: <5895.c170006619@nixpkgs.nixlore.dev>
In-Reply-To: <5895@nixpkgs.nixlore.dev>
References: <5895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5895#issuecomment-170006619
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat oh damn, I already wrote my own different patch for just perl-5.20, modeled on `nuke-refs`, and put it in staging. At some point I'll try to reconcile the two and see which is cleaner.
