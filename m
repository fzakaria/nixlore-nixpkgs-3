From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages: add a bunch
Date: Tue, 08 Nov 2016 08:46:03 +0000
Message-ID: <20219.c259078587@nixpkgs.nixlore.dev>
In-Reply-To: <20219@nixpkgs.nixlore.dev>
References: <20219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20219#issuecomment-259078587
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frederik Rietdijk notifications@github.com writes:

> Did you check whether tests were run?If you get something like 0 tests found it is not yet good.

Even if it has no tests in the source?

Fixed python3 tests for plyvel, others (and python2 plyvel) seem to have
no tests whatsoever.

> Did you check with all interpreter versions?

Only the default python2 and python3.
