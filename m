From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Harden(ed) NixOS
Date: Sun, 07 Jun 2015 01:41:35 +0000
Message-ID: <7220.c109670742@nixpkgs.nixlore.dev>
In-Reply-To: <7220@nixpkgs.nixlore.dev>
References: <7220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7220#issuecomment-109670742
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To raise the bar for security, see also what Qubes does: https://www.qubes-os.org/
Basically, running every application in its own isolated domain (they use Xen domains rather than Linux containers), with very restricted communication with other domains, in addition to usual capability restrictions.
