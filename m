From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt-unicode on kernel 5.x garbles the screen after short time working
Date: Tue, 18 Feb 2020 15:47:27 +0000
Message-ID: <80439.c587527771@nixpkgs.nixlore.dev>
In-Reply-To: <80439@nixpkgs.nixlore.dev>
References: <80439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80439#issuecomment-587527771
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea what could be: I would say it's the virtualisation messing with IO but it's very strange that only urxvt is affected. You could try running an strace on urxvt to see if the log indicates something around a few seconds after the start.
