From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: revert "remove types.optionSet", just deprecate
Date: Tue, 05 Mar 2019 00:10:22 +0000
Message-ID: <56857.c469479646@nixpkgs.nixlore.dev>
In-Reply-To: <56857@nixpkgs.nixlore.dev>
References: <56857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56857#issuecomment-469479646
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another alternative to consider is to backport the NixOps fix in its nixpkgs derivation, which is literally a 7 LOC diff.
