From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rambox: 0.5.13 -> 0.5.17
Date: Sun, 24 Jun 2018 03:57:09 +0000
Message-ID: <41777.c399727105@nixpkgs.nixlore.dev>
In-Reply-To: <41777@nixpkgs.nixlore.dev>
References: <41777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41777#issuecomment-399727105
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruhroh! Well I can confirm that link is dead, lame that it's so short-lived. New url (from https://www.sencha.com/products/extjs/cmd-download/ under Linux 64bit no-jre)) appears to be:

http://cdn.sencha.com/cmd/6.5.3.6/no-jre/SenchaCmd-6.5.3.6-linux-amd64.sh.zip

And of course sha256 will need to be fixed. And at least basic testing done to ensure everything still works but TBH I would very much expect it will.

I am AFK (sending from phone) and won't be able to put together a PR for this until tomorrow at the earliest (sorry!).  Hopefully this is enough information to workaround the problem or for someone else to submit a PR with the fix. Hope this helps, bug me if this isn't fixed soon. Thanks!
