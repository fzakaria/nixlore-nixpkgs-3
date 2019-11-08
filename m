From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xapian: 1.4.12 -> 1.4.13
Date: Fri, 08 Nov 2019 01:27:29 +0000
Message-ID: <72118.c551342729@nixpkgs.nixlore.dev>
In-Reply-To: <72118@nixpkgs.nixlore.dev>
References: <72118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72118#issuecomment-551342729
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting, it only happens on specific queries https://trac.xapian.org/ticket/796, and seems to be fixed on master https://github.com/xapian/xapian/commit/f4ed23d1. 
@jb55 do you think we need to apply that patch?
