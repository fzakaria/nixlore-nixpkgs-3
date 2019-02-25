From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] wget: 1.19.5 -> 1.20.1
Date: Mon, 25 Feb 2019 18:32:47 +0000
Message-ID: <56375.c467125564@nixpkgs.nixlore.dev>
In-Reply-To: <56375@nixpkgs.nixlore.dev>
References: <56375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56375#issuecomment-467125564
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Looks like it's quite complicated to backport the change to the old version.
Considering the changes in wget between 1.19.5 to 1.20.1 I don't think it's really worth it and just moving to the new version is probably a lot easier: http://git.savannah.gnu.org/cgit/wget.git/tree/NEWS
