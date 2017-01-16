From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Somewhat saner cross-compiling through bootstrapping
Date: Mon, 16 Jan 2017 05:23:54 +0000
Message-ID: <21915.c272776576@nixpkgs.nixlore.dev>
In-Reply-To: <21915@nixpkgs.nixlore.dev>
References: <21915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21915#issuecomment-272776576
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy ah yes, I'll make that message less scary looking as it's only temp in the larger scheme of things, not like something that should have been squashed.

Then again, this PR only sets up host vs target but doesn't actually utilize it, so I should indeed check if that commit is necessary.
