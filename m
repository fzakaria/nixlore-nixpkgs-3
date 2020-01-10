From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nibabel: unbreak tests/package
Date: Fri, 10 Jan 2020 23:14:21 +0000
Message-ID: <77472.c573242192@nixpkgs.nixlore.dev>
In-Reply-To: <77472@nixpkgs.nixlore.dev>
References: <77472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77472#issuecomment-573242192
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple tests fail on aarch64.  I've PR'ed one of them but can't reproduce the other on x64, so I've disabled them in the expression.

@ashgillman @jonringer
