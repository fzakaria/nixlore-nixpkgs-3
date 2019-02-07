From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [18.09] dovecot: fix CVE-2019-3814
Date: Thu, 07 Feb 2019 01:22:45 +0000
Message-ID: <55346.c461254770@nixpkgs.nixlore.dev>
In-Reply-To: <55346@nixpkgs.nixlore.dev>
References: <55346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55346#issuecomment-461254770
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! :+1: on those commits.

The one other change also looks like a useful bugfix to backport to me: https://github.com/dovecot/core/commit/964112f05ed534c528fc3dfe0d3b996964820d8d

See https://github.com/dovecot/core/compare/2.3.4...release-2.3.4.

@peti What do you think? IMHO bumping to 2.3.4.1 is preferable here because upstream seems to be doing a good job with their patch releases.
