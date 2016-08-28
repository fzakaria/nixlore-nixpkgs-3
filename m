From: "uwap" <uwap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dovecot requires mailUser and mailGroup for sieve
Date: Sun, 28 Aug 2016 16:23:37 +0000
Message-ID: <17702.c242983705@nixpkgs.nixlore.dev>
In-Reply-To: <17702@nixpkgs.nixlore.dev>
References: <17702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17702#issuecomment-242983705
X-GitHub-Login: uwap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if that works tbh. If not, it would suffice to just add another assertion that requires mailUser and mailGroup to be defined when sieveScripts is set.
