From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.tensorflow: wheel version
Date: Thu, 07 Jun 2018 10:51:55 +0000
Message-ID: <41259.c395378386@nixpkgs.nixlore.dev>
In-Reply-To: <41259@nixpkgs.nixlore.dev>
References: <41259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41259#issuecomment-395378386
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda If you're targetting py 3.6 it'll work, but not with eager graph execution. Would you care submitting a bug report?
I'd fix the issue right away, but I see also that the package `gast` is needed too, and it is currently not in nixpkgs.
