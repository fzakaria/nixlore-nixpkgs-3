From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 28 Jun 2018 11:24:55 +0000
Message-ID: <42721.c401002749@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-401002749
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build has failed, but it seems from the CI logs that the osx version used by the CI is xnu-osx-10.11.6. 

With our internal CI that runs on 10.13 the tests are all green.
