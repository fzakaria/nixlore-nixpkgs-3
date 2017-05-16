From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should lua have a setupHook?
Date: Tue, 16 May 2017 16:07:47 +0000
Message-ID: <25830.c301831740@nixpkgs.nixlore.dev>
In-Reply-To: <25830@nixpkgs.nixlore.dev>
References: <25830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25830#issuecomment-301831740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I didn't look into any details, but adding a hook into `buildLuaPackage` would seem a good idea.
