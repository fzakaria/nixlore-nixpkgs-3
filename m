From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Mon, 18 Jan 2016 21:44:13 +0000
Message-ID: <12459.c172662134@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-172662134
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Jan 18, 2016 at 01:27:20PM -0800, Peter Simons wrote:

> I cannot reproduce this problem. My `sendmail` works just fine:
>
> ```
> $ sendmail simons@cryp.to <<EOF
> > From: simons@cryp.to (Peter Simons)
> > To: simons@cryp.to
> > Subject: test mail
> > 
> > Hi!
> > EOF
> ```
>
> No error -- and the e-mail arrives OK.

What permissions you have on `/var/lib/postfix`?
I can check it on clean machine in next few hours.
