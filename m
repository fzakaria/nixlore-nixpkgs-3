From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cutegram: 2.7.0 -> 2.7.1
Date: Wed, 02 Mar 2016 05:46:50 +0000
Message-ID: <13497.c191075717@nixpkgs.nixlore.dev>
In-Reply-To: <13497@nixpkgs.nixlore.dev>
References: <13497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13497#issuecomment-191075717
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my... Now I have figured the problem.

In the github project page of Cutegram, the folder "asemantools" is a submodule or subproject. Maybe some "fetchgit" would be more appropriated - and far slower :-1:
