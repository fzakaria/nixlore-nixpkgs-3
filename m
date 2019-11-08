From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to build expat
Date: Fri, 08 Nov 2019 09:07:55 +0000
Message-ID: <71075.c551446890@nixpkgs.nixlore.dev>
In-Reply-To: <71075@nixpkgs.nixlore.dev>
References: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075#issuecomment-551446890
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, python3 has expat as dependency.

You just fix expat. Before your fix, the URL of the patch was returning 404, hence I opened the issue.

The expat used in those builds must have been cached for the days the original URL was available.

Am I wrong?
