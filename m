From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: remove dead npapi plugin code
Date: Thu, 16 Apr 2020 17:40:52 +0000
Message-ID: <85307.c614795916@nixpkgs.nixlore.dev>
In-Reply-To: <85307@nixpkgs.nixlore.dev>
References: <85307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85307#issuecomment-614795916
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking through `pkgs/applications/networking/browsers/mozilla-plugins/` and some use of grep, I am fairly sure that everything there except for the `flashplayer` is unused in nixpkgs. Should I add a commit to this pr for removing them, or over a new pr for that?
