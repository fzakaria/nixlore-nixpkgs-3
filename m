From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Fri, 18 Mar 2016 01:00:05 +0000
Message-ID: <13901.c198148817@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-198148817
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar Good point. /etc/cups/ssl requirement might be mac specific (maybe CUPS on mac is configured to require encryption by default). On PPD issue I can only say that my mac's CUPS client and NixOS server both have the same PPD and it works.
