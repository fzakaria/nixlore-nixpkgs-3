From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Systemd Upgrade Patches
Date: Wed, 09 Apr 2014 22:48:48 +0000
Message-ID: <1985.c40026015@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985#issuecomment-40026015
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we mainline those changes then? Systemd unfortunately relies on variables only present in kernel headers >= 3.10. Now that we are using kernel 3.12 by default I suppose I can bump those headers to 3.12 instead of 3.10
