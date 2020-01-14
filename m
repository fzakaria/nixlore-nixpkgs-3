From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swift: 5.0.2 -> 5.1.1
Date: Tue, 14 Jan 2020 22:19:57 +0000
Message-ID: <72120.r342877744@nixpkgs.nixlore.dev>
In-Reply-To: <72120@nixpkgs.nixlore.dev>
References: <72120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72120#pullrequestreview-342877744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff LGTM. However, the git history seems to have a lot of fixups. I don't expect this to just be a single commit, but it would be nice for a little consolidation.

https://nixos.org/nixpkgs/manual/#submitting-changes-making-patches

something like:
```
swift: refactor phase, patches, and docs
swift: 5.0.2 -> 5.1.1
swift: fix build and tests
```
