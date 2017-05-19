From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME3 screen/desktop sharing not working
Date: Fri, 19 May 2017 21:54:35 +0000
Message-ID: <25833.c302820246@nixpkgs.nixlore.dev>
In-Reply-To: <25833@nixpkgs.nixlore.dev>
References: <25833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25833#issuecomment-302820246
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added commit 0eff1d9f2af05353a827a3896ebcc2bce20d2fdd to master. Then backported all three commits to release-17.03.

Luckily I'm not experiencing the lack of persisted settings (mentioned in 0eff1d9f2af05353a827a3896ebcc2bce20d2fdd) on release-17.03. (Or it may be because I'm testing release-17.03 on a different machine than master branch.)

So GNOME screen sharing is working well now in release-17.03, as far as I can tell.
