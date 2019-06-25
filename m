From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Tue, 25 Jun 2019 20:27:27 +0000
Message-ID: <61671.c505609316@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-505609316
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin is `CAP_SYS_RESOURCE` only required in replication case? Is this fixing a problem not really related to replication?
