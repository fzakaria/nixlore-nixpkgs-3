From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig warning: "/etc/fonts/fonts.conf": blank doesn't take any effect anymore
Date: Wed, 31 Oct 2018 19:25:17 +0000
Message-ID: <40219.c434816489@nixpkgs.nixlore.dev>
In-Reply-To: <40219@nixpkgs.nixlore.dev>
References: <40219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40219#issuecomment-434816489
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @vadzimt Same for Chromium on 18.09; which renders Chromium unresponsive as well. Is there a workaround until there's a fix?

    Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"

EDIT: Upgrading to the chromium on unstable gets it usable again.
