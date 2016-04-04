From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove ruby_2_1 constraint on hruby
Date: Mon, 04 Apr 2016 17:24:10 +0000
Message-ID: <13920.c205404285@nixpkgs.nixlore.dev>
In-Reply-To: <13920@nixpkgs.nixlore.dev>
References: <13920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13920#issuecomment-205404285
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So just to be sure my PR was to remove the constraint on the specific 1.9 version tag of the ruby dependency. Of course `hruby` still depends on ruby (>= 2.x)
