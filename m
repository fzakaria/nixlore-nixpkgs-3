From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm-unstable: init at 2018-03-31
Date: Mon, 05 Nov 2018 08:01:46 +0000
Message-ID: <49770.c435785042@nixpkgs.nixlore.dev>
In-Reply-To: <49770@nixpkgs.nixlore.dev>
References: <49770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49770#issuecomment-435785042
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Darwin support is usually a good enough reason to add an extra version (if there is no stable source URL for that extra patch yet, I guess inlining is a better solution), or to add a small-ish amount of small-ish patches.

As for complete replacement, I want to know @vrthra opinion as the maintainer.

It looks like by the previous upstream standards, there should have been a couple of releases since the last one, so maybe after merging PR-86 you could ask about that…
