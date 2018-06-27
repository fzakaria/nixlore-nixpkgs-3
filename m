From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Firefox 61
Date: Wed, 27 Jun 2018 07:17:55 +0000
Message-ID: <42631.c400568425@nixpkgs.nixlore.dev>
In-Reply-To: <42631@nixpkgs.nixlore.dev>
References: <42631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42631#issuecomment-400568425
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reordered the commits since technically the firefox-bin also wants a newer nss.
The Firefox expression now has a new case fire versions >=61 to adjust our c++lib paths. I hope that fixes the build issues.

Will be gone for most of the day. Feel free to carry on from here. :)

@grahamcofborg build firefox
