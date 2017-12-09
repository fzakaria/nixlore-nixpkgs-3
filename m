From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piwik: 3.2.0 -> 3.2.1
Date: Sat, 09 Dec 2017 11:36:36 +0000
Message-ID: <32493.c350450990@nixpkgs.nixlore.dev>
In-Reply-To: <32493@nixpkgs.nixlore.dev>
References: <32493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32493#issuecomment-350450990
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb yes, this should indeed be backported, please! When I did the 3.2 release update, I did not notice it was not backported to stable, sorry.

Piwik only supports & update the most recent minor version of 2.X and 3.X - they use minor version vs patchlevel just to indicate whether any new features have landed or it's really just bug fixes and security updates.
