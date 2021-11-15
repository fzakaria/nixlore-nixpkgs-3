From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: /var/spool/nginx/proxy_temp/2/03/0000000032" failed (13: Permission denied)
Date: Mon, 15 Nov 2021 08:59:27 +0000
Message-ID: <87698.c968670672@nixpkgs.nixlore.dev>
In-Reply-To: <87698@nixpkgs.nixlore.dev>
References: <87698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87698#issuecomment-968670672
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had this issue on a 21.05 NixOS server. `/var/cache/nginx/` was owned by `nobody` after a reload
