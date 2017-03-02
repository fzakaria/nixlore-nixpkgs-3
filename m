From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift continuously fails
Date: Thu, 02 Mar 2017 12:14:12 +0000
Message-ID: <23363.c283637854@nixpkgs.nixlore.dev>
In-Reply-To: <23363@nixpkgs.nixlore.dev>
References: <23363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23363#issuecomment-283637854
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I think the best way now is to install and use redshift in the user
>   profile instead of the system profile, avoiding the error for now.

It is being run by the systemd user instance - it's just being run by
the wrong target.
