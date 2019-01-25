From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils: unbreak w/musl via upstream commits
Date: Fri, 25 Jan 2019 12:04:40 +0000
Message-ID: <54464.c457552672@nixpkgs.nixlore.dev>
In-Reply-To: <54464@nixpkgs.nixlore.dev>
References: <54464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54464#issuecomment-457552672
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wasn't sure fetchpatch would work re:bootstrap, can probably grab via fetchurlBoot but would need some fetchpatch (filterdiff) alternative to drop the changelog portions of the commits (I kept the commits separate in this PR to help make that clear, esp looking back later on).

Anyway maybe we can, but not sure how reasonable it'd be.  Maybe there's a nice way to do it, in which case I agree that's be preferable.
