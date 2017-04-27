From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Thu, 27 Apr 2017 07:00:20 +0000
Message-ID: <25240.c297629117@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297629117
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We actually have a real sw_vers in Darwin.DarwinTools but a fake one might be useful too.
