From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pytest: Add pytest_4 as its own attribute"
Date: Sun, 15 Sep 2019 08:23:23 +0000
Message-ID: <68807.c531545573@nixpkgs.nixlore.dev>
In-Reply-To: <68807@nixpkgs.nixlore.dev>
References: <68807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68807#issuecomment-531545573
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest is an exception as we only use it as a test-time dependency and it's a pretty crucial one in that. We can keep 4 explicit now but we should avoid using it if we can.
