From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 16:07:56 +0000
Message-ID: <20576.c301118611@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301118611
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can make it crash by doing 'Save as draft' on a mail when no account is set up.

That may--or may not--be a packaging problem. The KDE PIM team *really* loves null pointers. 😉 

> Installing oxygen-icons5 does not help, not even when it is followed by kbuildsycoca5.

The default icon theme is `breeze-icons`; does it help to install those? It is also possible that Qt is trying to imitate your GTK theme, which seems to be its fallback if KDE is not running.
