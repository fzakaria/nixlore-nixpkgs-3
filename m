From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.django-simple-captcha: init at 0.5.12
Date: Thu, 26 Dec 2019 17:04:53 +0000
Message-ID: <76515.r336568535@nixpkgs.nixlore.dev>
In-Reply-To: <76515@nixpkgs.nixlore.dev>
References: <76515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76515#pullrequestreview-336568535
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

otherwise LGTM

NIT: the ordering of the packages should probably go in a separate commit, as that's much more likely to cause merge conflicts if these packages needed to be cherry-picked
