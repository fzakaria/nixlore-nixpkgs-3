From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3 man & doc
Date: Mon, 17 Jul 2017 19:26:08 +0000
Message-ID: <27068.r47562276@nixpkgs.nixlore.dev>
In-Reply-To: <27068@nixpkgs.nixlore.dev>
References: <27068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27068#pullrequestreview-47562276
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems a bit strange to make a whole helper for this copy task.

I created the helper because it’s non-trivial shell code to get right and might be useful for other packages (aka `build-support`). Plus, there’s a few tests that will be included in the upcoming test suite for build-support.
