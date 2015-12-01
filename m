From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not adequately sandboxed on Linux 3.4
Date: Tue, 01 Dec 2015 12:02:30 +0000
Message-ID: <895.c160947185@nixpkgs.nixlore.dev>
In-Reply-To: <895@nixpkgs.nixlore.dev>
References: <895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/895#issuecomment-160947185
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig I think I understand now. Is there precedent for installing binaries outside the Nix store? Or perhaps, in order to install to something like $XDG_DATA_HOME, we install on first run via a wrapper script around Chromium. Just brainstorming...
