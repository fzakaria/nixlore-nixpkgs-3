From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.50 -> 0.54.0
Date: Fri, 22 Feb 2019 16:24:44 +0000
Message-ID: <55915.c466455913@nixpkgs.nixlore.dev>
In-Reply-To: <55915@nixpkgs.nixlore.dev>
References: <55915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55915#issuecomment-466455913
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've asked about it being a bug in `vgo2nix` and will await his reply, it's probably due to the way the `replace` directive works. Regarding `macOS`, I had to manually compile and test `git` there, so it took forever on my machine to actually build it so it's probably similar on the `macOS` tester. But yeah, it should be fine to merge as-is, it works on both my machine.
