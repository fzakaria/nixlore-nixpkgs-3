From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVidia Prime Render sync doesn't work with vdpau
Date: Mon, 30 Mar 2020 14:12:09 +0000
Message-ID: <83722.c606023841@nixpkgs.nixlore.dev>
In-Reply-To: <83722@nixpkgs.nixlore.dev>
References: <83722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83722#issuecomment-606023841
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sync != offload, although `vdpauinfo` should be working in Prime SYNC as well.
