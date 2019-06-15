From: "joakim1999" <joakim1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 64-bit wine prefix creation fails to copy 32-bit libraries due to wrapper
Date: Sat, 15 Jun 2019 19:05:28 +0000
Message-ID: <63170.c502391649@nixpkgs.nixlore.dev>
In-Reply-To: <63170@nixpkgs.nixlore.dev>
References: <63170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63170#issuecomment-502391649
X-GitHub-Login: joakim1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that gstreamerSupport is the only thing that makes wine needed to be wrapped. Installing wineWowPackages.base is a workaround for this issue.
