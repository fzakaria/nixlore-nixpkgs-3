From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eksctl: init at 0.1.35
Date: Thu, 13 Jun 2019 03:00:06 +0000
Message-ID: <63041.c501529742@nixpkgs.nixlore.dev>
In-Reply-To: <63041@nixpkgs.nixlore.dev>
References: <63041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63041#issuecomment-501529742
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg Thanks for the review!
I need the custom buildPhase, because
1. I want to add `netgo` and `release` tag.
2. We do not need to build `result-bin/bin/build`
