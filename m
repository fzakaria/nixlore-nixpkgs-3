From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] firefox-esr-52: remove, it's EOL around now
Date: Thu, 30 Aug 2018 23:17:21 +0000
Message-ID: <45787.c417497998@nixpkgs.nixlore.dev>
In-Reply-To: <45787@nixpkgs.nixlore.dev>
References: <45787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45787#issuecomment-417497998
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij thanks for explaining. I'm fine with that, and thanks to SLNOS community for maintaining it. 

But I guess the difference between `torbrowser` (bundle from Tor Project) and `firefoxPackages.tor-browser` (which is built differently) can be confusing for many users. Maybe this could be more clearly documented (somehow?) so users know what they're installing and can make an informed choice.
