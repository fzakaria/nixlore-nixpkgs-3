From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.22.0 -> 0.23.0
Date: Thu, 07 Mar 2019 14:35:54 +0000
Message-ID: <56587.c470549256@nixpkgs.nixlore.dev>
In-Reply-To: <56587@nixpkgs.nixlore.dev>
References: <56587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56587#issuecomment-470549256
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No I mean I can't build the derivation with sandbox enabled even without this patch.

If you check out a5aca72f93715ea7a44e47028ed1404ec1efb525 (update to 0.22), you can download bazel 0.22 from the darwin binary cache, so I assume it *did* work with sandbox enabled before this PR.
