From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] websocat: Fix on macOS
Date: Tue, 19 Mar 2019 14:35:29 +0000
Message-ID: <57895.r216196637@nixpkgs.nixlore.dev>
In-Reply-To: <57895@nixpkgs.nixlore.dev>
References: <57895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57895#pullrequestreview-216196637
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Test failures from ofborg look legitimate -- notably, we'll have to skip the tests on macOS it seems like due to `EPERM` errors...
