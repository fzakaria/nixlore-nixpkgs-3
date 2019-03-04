From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] w3m: 0.5.3+git20180125 -> 0.5.3+git20190105
Date: Mon, 04 Mar 2019 13:14:24 +0000
Message-ID: <56802.c469248625@nixpkgs.nixlore.dev>
In-Reply-To: <56802@nixpkgs.nixlore.dev>
References: <56802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56802#issuecomment-469248625
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this causes a mass rebuild via `asciidoc`. Maybe we should get rid of that dependency...
