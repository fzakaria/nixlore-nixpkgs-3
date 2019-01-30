From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.grv: use buildGoPackage instead of buildGo19Package
Date: Wed, 30 Jan 2019 00:42:36 +0000
Message-ID: <54908.c458765941@nixpkgs.nixlore.dev>
In-Reply-To: <54908@nixpkgs.nixlore.dev>
References: <54908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54908#issuecomment-458765941
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build succeeds on Darwin again. The updated Go version seems to have removed the previously observed issue (6b7cefdc58b58b2550c7bd6a3f78988a206f866f).
