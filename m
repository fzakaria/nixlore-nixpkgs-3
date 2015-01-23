From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add uWSGI application server
Date: Fri, 23 Jan 2015 23:14:12 +0000
Message-ID: <5277.c71282920@nixpkgs.nixlore.dev>
In-Reply-To: <5277@nixpkgs.nixlore.dev>
References: <5277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5277#issuecomment-71282920
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prikhi Sorry for taking a long to answer. No, you are supposed to set `python2Packages` or `python3Packages` (depends on what you want) to a function which takes a set with packages and returns a list with needed ones.
