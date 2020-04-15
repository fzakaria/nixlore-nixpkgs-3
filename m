From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Wed, 15 Apr 2020 15:39:59 +0000
Message-ID: <85307.c614115399@nixpkgs.nixlore.dev>
In-Reply-To: <85307@nixpkgs.nixlore.dev>
References: <85307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307#issuecomment-614115399
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the plugins in `pkgs/applications/networking/browsers/mozilla-plugins/` can probably be removed as well. Not sure if something else is still using them though.
