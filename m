From: "winniequinn" <winniequinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: use aspcud on darwin
Date: Sun, 17 Sep 2017 21:37:26 +0000
Message-ID: <29336.c330093161@nixpkgs.nixlore.dev>
In-Reply-To: <29336@nixpkgs.nixlore.dev>
References: <29336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29336#issuecomment-330093161
X-GitHub-Login: winniequinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like CI is failing due to [csv 1.7](https://opam.ocaml.org/packages/csv/csv.1.7/) having a broken download URL. I do not believe anything I changed could have caused this but I'm reaching out to the maintainer regardless as it needs to be fixed.
