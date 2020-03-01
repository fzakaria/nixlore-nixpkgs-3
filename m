From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Sun, 01 Mar 2020 19:02:19 +0000
Message-ID: <80528.c593132348@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-593132348
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I see, that's a bummer.

Would you think reverting 0566b5ce19fabe3c70ab1f56415dd8a019fa0aa8 in `master` would be appropriate? We could re-apply it once there's a satisfactory resolution to this which seems would include work on both our part and the upstream maintainers'.
