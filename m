From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update mutt to 1.6.2
Date: Sat, 09 Jul 2016 01:43:34 +0000
Message-ID: <16772.c231507576@nixpkgs.nixlore.dev>
In-Reply-To: <16772@nixpkgs.nixlore.dev>
References: <16772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16772#issuecomment-231507576
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see from the commits in the mutt repo on bitbucket the sidebar patch was indeed merged however "sidebar" is not even mentioned in the [source for 1.6.2](http://ftp.mutt.org/pub/mutt/mut-1.6.2.tar.gz). This is strange because it seems to me the patch was integrated before the 1.6.2 release but I may be wrong.
EDIT:
I have found the changelog in the mailing list:

> This is a bug-fix only release, fixing two issues found in 1.6.1:
> - Fix infinite loop when help is bound to a named key combination.
> - Check $pgp_autoinline and $pgp_replyinline if oppenc is set.

So it's not in the release yet.
