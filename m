From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Thu, 03 Dec 2026 13:59:15 +0000
Message-ID: <506145.r6171216109@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#pullrequestreview-6171216109
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203135915.sEoGGttjePf8mtVBlAAK8okG4UCOQvpOGxYQJKpe7-Q@z>

Changes requested.

`test_startup_time_stays_within_a_ratio_of_click` failed in my second nixpkgs-review-gha run and passed in the first, with identical code:
https://github.com/gonsolo/nixpkgs-review-gha/actions/runs/47117031138
I think we should add it to `disabledTests` in click-extra.
