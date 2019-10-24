From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Repaired pythonModules.qscintilla-qt5
Date: Thu, 24 Oct 2019 19:22:15 +0000
Message-ID: <71641.r306808454@nixpkgs.nixlore.dev>
In-Reply-To: <71641@nixpkgs.nixlore.dev>
References: <71641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71641#pullrequestreview-306808454
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change itself looks good to me. The two commits should probably be squashed into a single one with commit message `pythonPackages.qscintilla-qt5: fix build`. (Especially since ad2bc2e not only replaces `sed` by `substituteInPlace`, but also makes the fix actually take effect.)
