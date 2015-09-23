From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensmtpd: 5.4.5p1 -> 5.7.1p1
Date: Wed, 23 Sep 2015 18:08:21 +0000
Message-ID: <9955.c142683622@nixpkgs.nixlore.dev>
In-Reply-To: <9955@nixpkgs.nixlore.dev>
References: <9955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9955#issuecomment-142683622
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One common solution is patch it for an environment variable, then provide a wrapper-function `opensmtp-with-filters` or similar that allows you to declaratively specify filters in a build.
