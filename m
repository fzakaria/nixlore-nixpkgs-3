From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: disable Python metadata check
Date: Fri, 25 Dec 2026 15:46:36 +0000
Message-ID: <607213.c8070263866@nixpkgs.nixlore.dev>
In-Reply-To: <607213@nixpkgs.nixlore.dev>
References: <607213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607213#issuecomment-8070263866
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, over 100 leaf packages broke when that became the default earlier today, I'm still not 100% sure when it is best to disable the check or rename pname and fix metadata version.
