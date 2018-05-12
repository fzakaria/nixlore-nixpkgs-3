From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sasmodels: fix build
Date: Sat, 12 May 2018 20:14:49 +0000
Message-ID: <40381.c388580126@nixpkgs.nixlore.dev>
In-Reply-To: <40381@nixpkgs.nixlore.dev>
References: <40381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40381#issuecomment-388580126
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda @xeji thanks a lot for your feedback! I applied it and performed a bump to the latest revision (for now) as it provides proper configuration for the `py.test` suite (have a look at https://github.com/SasView/sasmodels/commit/a69d8cd7ece8a1df933b123d2e032197783d80b4 and the following commits for further reference)
