From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus-engines.table: fix after update of settings infrastructure
Date: Mon, 19 Aug 2019 17:51:53 +0000
Message-ID: <61978.c522685231@nixpkgs.nixlore.dev>
In-Reply-To: <61978@nixpkgs.nixlore.dev>
References: <61978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61978#issuecomment-522685231
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for leaving this for a while. After a quick test, I'm sufficiently convinced that we don't need the `postFixup`, so I have removed it.
