From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 16:05:36 +0000
Message-ID: <17460.c237600678@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237600678
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no grsec options pertaining to unprivileged unshare nor is there anything about it in the docs. As far as I can tell, all the namespace related kernel configs are enabled also in the grsec kernel (i.e., it doesn't appear to deselect anything either). I suppose the reason why this all appears to work on arch linux is only due to being able to use the suid helper.
