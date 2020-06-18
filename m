From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] openconnect: patch CVE-2020-12105 & CVE-2020-12823
Date: Thu, 18 Jun 2020 00:07:10 +0000
Message-ID: <88208.c645689979@nixpkgs.nixlore.dev>
In-Reply-To: <88208@nixpkgs.nixlore.dev>
References: <88208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88208#issuecomment-645689979
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport of #88095. Is bumping the version OK as opposed to including the CVE patches?

This depends, sometimes the new versions will be bugfixes and features and won't be backwards compatible. In a general sense, whatever is the smallest change surface feasible is likely to have the least amount of side effects because it's more testable and audit-able.
