From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: propagate setuptools
Date: Tue, 10 Sep 2019 14:17:00 +0000
Message-ID: <68314.c529956582@nixpkgs.nixlore.dev>
In-Reply-To: <68314@nixpkgs.nixlore.dev>
References: <68314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68314#issuecomment-529956582
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing 19.09 I realized that `matrix-synapse` is also affected by this. So I guess it would make sense to create a PR with a fix for `matrix-synapse` against `release-19.09`?
