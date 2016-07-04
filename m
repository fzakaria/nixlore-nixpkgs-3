From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Mon, 04 Jul 2016 14:52:43 +0000
Message-ID: <15083.c230307641@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-230307641
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce on current `nixos-unstable`; `locate` appears to be working fine and I see no "Failed at step NAMESPACE" errors in `journalctl -u update-locatedb.service`.
