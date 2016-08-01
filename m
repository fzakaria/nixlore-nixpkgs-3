From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Mon, 01 Aug 2016 11:09:38 +0000
Message-ID: <15862.c236552793@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-236552793
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin it works for me, without doing any changes to my config which is nice and ppl wont be surprised. merging it and if it does not work for somebody we can fix it or in the worse case revert this PR.

also we need to add this to changelog and to documentation. especially mentioning all those "recommended" options. you think you would have time to write it? nothing big just so people are aware of this features.
