From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.29.0 -> 1.0.0
Date: Fri, 11 Oct 2019 17:02:57 +0000
Message-ID: <69252.c541145113@nixpkgs.nixlore.dev>
In-Reply-To: <69252@nixpkgs.nixlore.dev>
References: <69252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69252#issuecomment-541145113
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This smells like the same error as in https://github.com/NixOS/nixpkgs/pull/66723#issuecomment-529590629, so pinging @aherrmann here - this might already be halfway broken in master on Darwin, the version bump now just exercises more  code paths.

What do you think about merging this PR into master as-is, rebasing #66723 on top of it, and fix the darwin problems in there too?
