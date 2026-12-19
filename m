From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 5.3.0 -> 5.3.1, add xmpp, fix tests
Date: Sat, 19 Dec 2026 19:15:44 +0000
Message-ID: <604756.c7873150158@nixpkgs.nixlore.dev>
In-Reply-To: <604756@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756#issuecomment-7873150158
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219191544.Ut-6ZV3I4PTSGkph0I59jZQyY9gwiFXTDf_xmclqrMs@z>

does the xmpp significantly increase the closure size?

With these two statements [from the docs](https://rssguard.readthedocs.io/en/stable/services/xmpp.html#xmpp) I wonder if we should make it a default-false bool in the package build.

> This is a specialized, experimental integration rather than a complete chat client.
> The XMPP plugin is available only in RSS Guard builds based on Qt 6, and a packager may choose not to include it.
