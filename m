From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea: fix problems with openjdk8
Date: Mon, 20 Jun 2016 12:47:30 +0000
Message-ID: <12568.c227132292@nixpkgs.nixlore.dev>
In-Reply-To: <12568@nixpkgs.nixlore.dev>
References: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-227132292
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. For me it looks it just cannot be overridden. I think it used to be possible (I got instructions for that when openjdk was temporarily unsupported).

On 20. kesäkuuta 2016 klo 14.09 +0300, Edward Tjörnhammarnotifications@github.com, wrote:

> @datakurre(https://github.com/datakurre)did you try usingoverrideDerivation? i.e.
> 
> pycharmOrcle = lib.overrideDerivation(idea.pycharm-professional) (attrs: {    jdk = oraclejdk8;   });
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly,view it on GitHub(https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-227113934), ormute the thread(https://github.com/notifications/unsubscribe/AAJyv8uG4cRIrqOovJZjUQwaoSC_U2aCks5qNnTogaJpZM4HK6vR).
