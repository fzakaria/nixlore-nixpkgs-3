From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make pulseaudio optional for Qt 5
Date: Tue, 23 Sep 2014 07:15:26 +0000
Message-ID: <4221.c56483548@nixpkgs.nixlore.dev>
In-Reply-To: <4221@nixpkgs.nixlore.dev>
References: <4221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4221#issuecomment-56483548
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't that pretty much disable Hydra for those users? 

Perhaps. Maybe we could build a second version without pulse if there's a big demand. This just goes down to the old discussion that we can't customise packages very well without incurring a huge hit by not being able to use Hydra.

> And what's the big benefit?

I except to not have pulseaudio anywhere near me if I set `config.pulseaudio.enable = false;`. Whether it's a ‘big’ benefit or not is arguable, it just seems like a configuration failure.
