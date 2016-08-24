From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] keepassx2-http: init at 2.0.2 | github fork with http-module
Date: Wed, 24 Aug 2016 06:11:11 +0000
Message-ID: <17778.c241966939@nixpkgs.nixlore.dev>
In-Reply-To: <17778@nixpkgs.nixlore.dev>
References: <17778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17778#issuecomment-241966939
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah no need. Plenty of packages have proper tags upstream that are being omitted in favor of a date. If it was a library, APIs might have been an issue but it's not here.
If you're really itching to make the tag explicit, you might be able to get away with a version attribute under meta. I'm almost confident it's superfluous to the name field so it shouldn't conflict. But a seasoned reviewer will need to confirm this ;)
