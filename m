From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opening libreoffice writer's open dialog causes an immediate quit of the application
Date: Mon, 02 Sep 2013 14:30:30 +0000
Message-ID: <759.c23663377@nixpkgs.nixlore.dev>
In-Reply-To: <759@nixpkgs.nixlore.dev>
References: <759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/759#issuecomment-23663377
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Sep 02, 2013 at 07:29:10AM -0700, Vladimír Čunát wrote:

> Some KDE apps (e.g. kate) do this for me, I seem to have something in environment that makes many KDE apps generally unstable. This plagues me for more than a year, and still I have no clue what causes it. But maybe this is a separate issue...

I always repeat the same, but are you sure isn't it a QT_PLUGIN__, KDE_PLUGIN__
... env var doing the noise?

Try with a clean ~/.kde too. That uses to hold direct store references,
defeating any nixos-rebuild changing paths.
