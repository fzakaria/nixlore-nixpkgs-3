From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Tue, 10 Sep 2019 03:46:11 +0000
Message-ID: <61671.c529756376@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-529756376
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin I rebased this PR on top of current master. It seems to pass both with and without `nixos/mysql: add capabilities - enable resource allocation - b11c30b` applied.

Was it added to fix some warnings, or what was the reasoning behind it?
