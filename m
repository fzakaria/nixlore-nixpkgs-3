From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-storage-python
Date: Fri, 18 Jan 2019 16:10:09 +0000
Message-ID: <54261.c455599293@nixpkgs.nixlore.dev>
In-Reply-To: <54261@nixpkgs.nixlore.dev>
References: <54261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54261#issuecomment-455599293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure whether this should be separate commits, or 1 single commit?

Separate ones. And they should have `pythonPackages` in the commit message.

> How to resolve the setup.py condition on Python 2?

`+ lib.optional (!isPy3k) futures`
