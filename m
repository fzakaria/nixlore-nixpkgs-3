From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati-drivers fails to build on latest unstable
Date: Thu, 16 Jul 2015 15:00:15 +0000
Message-ID: <8856.c121981689@nixpkgs.nixlore.dev>
In-Reply-To: <8856@nixpkgs.nixlore.dev>
References: <8856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8856#issuecomment-121981689
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know anything about the ATI/AMD drivers, but that hardware is common enough that the channel should not update if the drivers fail to build. Perhaps we can add a test?

/cc maintainers @MarcWeber @offlinehacker @geerds
