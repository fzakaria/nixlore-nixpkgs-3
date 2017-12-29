From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: Add QT_QPA_PLATFORM_PLUGIN_PATH
Date: Fri, 29 Dec 2017 01:09:55 +0000
Message-ID: <33146.c354383133@nixpkgs.nixlore.dev>
In-Reply-To: <33146@nixpkgs.nixlore.dev>
References: <33146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33146#issuecomment-354383133
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grepping for QT_QPA_PLATFORM_PLUGIN_PATH in nixpkgs suggests a couple other packages doing this as well.

I see, but note that many anti-patterns propagate via copy-n-paste. I'll defer to the qt maintainers on this one.
