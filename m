From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 57.0.2987.133 -> 58.0.3029.96
Date: Sun, 07 May 2017 18:05:15 +0000
Message-ID: <25508.c299723444@nixpkgs.nixlore.dev>
In-Reply-To: <25508@nixpkgs.nixlore.dev>
References: <25508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25508#issuecomment-299723444
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agh crap, I failed to realize that this would affect the chromium builds and not just the google-chrome debs.  Is there an obvious fix?  Please feel free to revert this commit if it's going to take a while to find a proper fix, because I won't have time to work on it until tomorrow.
