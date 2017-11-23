From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update Zotero 5 standalone client
Date: Thu, 23 Nov 2017 09:24:48 +0000
Message-ID: <31479.c346566398@nixpkgs.nixlore.dev>
In-Reply-To: <31479@nixpkgs.nixlore.dev>
References: <31479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31479#issuecomment-346566398
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nico202 Maybe this has to do with your library location then?  I have had my library separate, and my standalone installation does not seem to have picked up my plugins.

I think that standalone zotero should actually be working without knowing anything about your day-to-day firefox.  As far as I understand, they basically ship their own version of the firefox internals with zotero.  Maybe it is some kind of conflict between these two?
