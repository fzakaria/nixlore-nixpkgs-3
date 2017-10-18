From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build Tensorflow from source
Date: Wed, 18 Oct 2017 03:19:37 +0000
Message-ID: <30434.c337448968@nixpkgs.nixlore.dev>
In-Reply-To: <30434@nixpkgs.nixlore.dev>
References: <30434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30434#issuecomment-337448968
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to be able make the flags available anyway, I am guessing that they make quite a bit of performance difference. Also, some options are pretty much safe to enable (SSE) since they were introduced on CPUs 10 years ago. (Who is using tensorflow on such old machines?)
