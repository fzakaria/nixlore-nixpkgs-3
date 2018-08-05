From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: explicitly use python2Packages
Date: Sun, 05 Aug 2018 19:49:11 +0000
Message-ID: <44413.c410543379@nixpkgs.nixlore.dev>
In-Reply-To: <44413@nixpkgs.nixlore.dev>
References: <44413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44413#issuecomment-410543379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arch builds both ansible and ansible-lint with python3.

Arch ships ansible 2.6, which has not even been released according to https://docs.ansible.com/ansible/latest/reference_appendices/release_and_maintenance.html#id13 but is nevertheless available on PyPI.
As mentioned in the PR linked to above, we ship 2.4 and 2.5 with 2.4 officially not supporting Python 3.
