From: "ylwghst" <ylwghst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin 7.0.2 tabs crash
Date: Fri, 18 Aug 2017 20:46:47 +0000
Message-ID: <27759.c323456985@nixpkgs.nixlore.dev>
In-Reply-To: <27759@nixpkgs.nixlore.dev>
References: <27759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27759#issuecomment-323456985
X-GitHub-Login: ylwghst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 7.0.3 tor-browser all tabs are still crashing.

Can be fixed by setting this in about:config

browser.tabs.remote.autostart = false
browser.tabs.remote.autostart.2 = false

We need to set these as default.
