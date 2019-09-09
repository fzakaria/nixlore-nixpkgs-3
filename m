From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nc` doesnt' find system certificate store anymore
Date: Mon, 09 Sep 2019 15:46:08 +0000
Message-ID: <68286.c529541497@nixpkgs.nixlore.dev>
In-Reply-To: <68286@nixpkgs.nixlore.dev>
References: <68286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68286#issuecomment-529541497
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@d-goldin That doesn't sound too bad. Do you mind opening a PR for that? You can use `lib.versionAtLeast` to gate it behind a version switch?
