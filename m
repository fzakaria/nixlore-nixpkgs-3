From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Fix build on Darwin
Date: Tue, 17 Dec 2019 01:57:28 +0000
Message-ID: <75785.c566344564@nixpkgs.nixlore.dev>
In-Reply-To: <75785@nixpkgs.nixlore.dev>
References: <75785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75785#issuecomment-566344564
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be split in two commits. The TCL change on darwin looks isolated from the weechat change. Probably a good idea to move this through staging first as well.
