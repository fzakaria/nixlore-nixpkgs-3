From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 20:06:09 +0000
Message-ID: <20576.c301173256@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301173256
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Including oxygen-icons5 with akondi does not solve the icon problem.

Try running with the environment variable `XDG_CURRENT_DESKTOP=KDE`.

> That's probably caused by the fact that @ttuegel's branch uses Qt 5.8.0 and NixOS 17.0.3 is on Qt 5.6.2.

That isn't supposed to happen anymore because the QPA plugin path is hardcoded. I will investigate.
