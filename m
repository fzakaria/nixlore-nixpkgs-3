From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add section on fetching sources
Date: Fri, 15 May 2015 12:09:14 +0000
Message-ID: <7635.c102382204@nixpkgs.nixlore.dev>
In-Reply-To: <7635@nixpkgs.nixlore.dev>
References: <7635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7635#issuecomment-102382204
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman Agreed. In general I think it is better to have a policy than not having one, even if I happen to disagree with it. It would be nice though if we had a more formalized way of reaching consensus regarding matters of policy.

Anyway to give some more background to this PR; It was prompted by [this SO question](http://stackoverflow.com/questions/29075927/how-to-modify-a-nixos-package-configuration). I think that it is good design not having proxied corporate users nixpkgoverride core(meaning very basic and almost always pulled in when switching) derivation src attributes, as it hinders adoption. The main felon here being `fetchgit + git://` combos.
