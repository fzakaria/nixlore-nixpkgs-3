From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: fix libatomic detection
Date: Sun, 22 Sep 2019 21:52:22 +0000
Message-ID: <69268.r291529179@nixpkgs.nixlore.dev>
In-Reply-To: <69268@nixpkgs.nixlore.dev>
References: <69268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69268#pullrequestreview-291529179
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for making this PR. I have tested that the patch fixes the build on native armv6l and armv7l.

You probably already saw this, but for reference this patch has been submitted upstream as https://github.com/aws/aws-sdk-cpp/pull/1243

Reviewed-by: lopsided98 <lopsided98@users.noreply.github.com>
