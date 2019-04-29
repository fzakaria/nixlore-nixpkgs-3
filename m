From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Mon, 29 Apr 2019 09:58:03 +0000
Message-ID: <44086.c487522462@nixpkgs.nixlore.dev>
In-Reply-To: <44086@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#issuecomment-487522462
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/b5651b3544efab70923b5e2759d158896cc2cf5e: Rebased to master
- Updated djangoql to the latest release
- Provide django-filter, django-crispy-forms as [private implementations](https://github.com/NixOS/nixpkgs/tree/69fd4abc27bb59f8d92dd65e69afe04395025c6a/pkgs/applications/office/paperless/python-modules), because 
  we use unreleased versions and patches to make them compatible with the current nixpkgs
  python package env.
