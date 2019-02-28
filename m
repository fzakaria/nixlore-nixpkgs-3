From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.13.3 -> 1.13.4
Date: Thu, 28 Feb 2019 21:44:36 +0000
Message-ID: <56543.c468450627@nixpkgs.nixlore.dev>
In-Reply-To: <56543@nixpkgs.nixlore.dev>
References: <56543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56543#issuecomment-468450627
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot thank you. In general there is no need to open a new PR for a simple backport. Just mention in the original PR that it should be backported. We prefer to `git cherry-pick -x` from master to the release branch because that makes it easier to track the changes.
