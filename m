From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: add upstream pcm interval patch to fix audio
Date: Thu, 10 Jan 2019 20:45:15 +0000
Message-ID: <53552.c453246870@nixpkgs.nixlore.dev>
In-Reply-To: <53552@nixpkgs.nixlore.dev>
References: <53552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53552#issuecomment-453246870
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned up the commit message and pushed to staging as of 40ce44f67562d538b397be693bda2afb0b68c323, since I have tested this package for the past few weeks and ofborg found no issues, and because I don't see any maintainers to ping. Furthermore, other linux distributions have had this patch included in their alsa-lib packages for enough time that any serious regressions would have been reported

Nonetheless, please feel free to ping me about any issues that might arise and I'd be happy to help fix it, or revert.
