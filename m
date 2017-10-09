From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildLuaPackage: set makeFlags directly instead of through preBuild
Date: Mon, 09 Oct 2017 16:22:26 +0000
Message-ID: <29954.c335208201@nixpkgs.nixlore.dev>
In-Reply-To: <29954@nixpkgs.nixlore.dev>
References: <29954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29954#issuecomment-335208201
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready for merge now, I tested building all the rest and they work. Perhaps the macOS build failure for cjson happens without this change as well.
