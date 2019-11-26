From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk package fails to install: Source 404
Date: Tue, 26 Nov 2019 06:35:08 +0000
Message-ID: <74248.c558482854@nixpkgs.nixlore.dev>
In-Reply-To: <74248@nixpkgs.nixlore.dev>
References: <74248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74248#issuecomment-558482854
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly enforce something like this for all URLs? https://github.com/NixOS/nixpkgs/pull/73771

Or possibly build a fallback mirroring similar to what is being done with archive.org here for all URLs that have a good chance of disappearing?
