From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP python37Packages.textacy: fixing broken package
Date: Thu, 18 Jul 2019 20:30:49 +0000
Message-ID: <65022.r263890870@nixpkgs.nixlore.dev>
In-Reply-To: <65022@nixpkgs.nixlore.dev>
References: <65022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65022#pullrequestreview-263890870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is in an invalid state.

I tried enabling tests, and found that it was broken by scikit-learn

issue submitted upstream here:
https://github.com/chartbeat-labs/textacy/issues/260
