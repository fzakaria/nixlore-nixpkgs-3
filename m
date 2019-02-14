From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Thu, 14 Feb 2019 21:16:28 +0000
Message-ID: <54890.c463800167@nixpkgs.nixlore.dev>
In-Reply-To: <54890@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#issuecomment-463800167
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda No problem. I was the one who pushed a broken commit.

The Python 3 builds are the most important ones, as the scikit-build testsuite will tell if Python's sysconfig is working (fixed by #54486, which was merged into unstable-next).
