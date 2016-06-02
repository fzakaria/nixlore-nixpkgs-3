From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update rustc to master
Date: Thu, 02 Jun 2016 14:24:50 +0000
Message-ID: <15875.c223307775@nixpkgs.nixlore.dev>
In-Reply-To: <15875@nixpkgs.nixlore.dev>
References: <15875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15875#issuecomment-223307775
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, is there a reason to keep `head` in nixpkgs? The general consensus is to keep unstable packages only if there is a demand for it - especially for nightlies which have a high tendency to grow stale and even get outdated with newer releases. We don't want `rustcBeta` or `rustcHead` to be older than `rustcStable`
