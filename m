From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjpeg-6b patch source URLs are dead
Date: Sun, 02 Oct 2016 01:01:17 +0000
Message-ID: <18346.c250947211@nixpkgs.nixlore.dev>
In-Reply-To: <18346@nixpkgs.nixlore.dev>
References: <18346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18346#issuecomment-250947211
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin I think these should work:

https://trac.macports.org/browser/trunk/dports/graphics/jpeg/files/patch-ltconfig?rev=61349&format=raw

https://trac.macports.org/browser/trunk/dports/graphics/jpeg/files/patch-ltmain.sh?rev=61349&format=raw

If not, try walking revisions back in https://trac.macports.org/browser/trunk/dports/graphics/jpeg/Portfile?rev=61349 and try out different patch versions.

(EDIT) Note, since I don't have a mac I can't do it myself.
