From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: Fix perl-substitution in rrsync
Date: Tue, 31 Dec 2019 00:30:16 +0000
Message-ID: <76721.c569836168@nixpkgs.nixlore.dev>
In-Reply-To: <76721@nixpkgs.nixlore.dev>
References: <76721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76721#issuecomment-569836168
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the diff LGTM, but the base branch is wrong. Please target master, then we can backport it to `release-19.09`
