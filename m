From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [18.09] qt511: 5.11.1 -> 5.11.3, qt56 & qt59 security fixes
Date: Fri, 15 Feb 2019 17:10:02 +0000
Message-ID: <55089.c464126250@nixpkgs.nixlore.dev>
In-Reply-To: <55089@nixpkgs.nixlore.dev>
References: <55089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55089#issuecomment-464126250
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah you should just need to backport 81531046e84d1159be0eebfd5fb18e7ea174495f as well.
