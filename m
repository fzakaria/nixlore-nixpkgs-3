From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: add extraArguments option for mysqld
Date: Sat, 27 Apr 2019 00:39:26 +0000
Message-ID: <31675.r231400673@nixpkgs.nixlore.dev>
In-Reply-To: <31675@nixpkgs.nixlore.dev>
References: <31675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31675#pullrequestreview-231400673
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good and useful!
Please also change `concatStringsSep` to `escapeShellArgs` :)
