From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Fri, 10 Aug 2018 08:29:37 +0000
Message-ID: <42885.c412014493@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-412014493
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last build failure is due to an incorrect rebasing of this branch that removed the 9315760 fix (patch perl interpreter path). Sorry about this. 

I've cherrypicked this commit again (1704265)  and updated the source URL (it has moved since I've opened this PR).

@matthewbauer @gebner Can you please start a new build please?
