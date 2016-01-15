From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/meta.xml: don't encourage users to add a meta.version attribute
Date: Fri, 15 Jan 2016 01:22:29 +0000
Message-ID: <12156.c171836331@nixpkgs.nixlore.dev>
In-Reply-To: <12156@nixpkgs.nixlore.dev>
References: <12156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12156#issuecomment-171836331
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My two cents:
The version attribute is useful because of parsing problems. There are many softwares and their versioning varies.
It could be made as I am doing for now: putting it as meta.version or something like.
