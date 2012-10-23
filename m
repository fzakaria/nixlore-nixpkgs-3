From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mostly blank screen after x-updates merge.
Date: Tue, 23 Oct 2012 10:44:52 +0000
Message-ID: <163.c9697581@nixpkgs.nixlore.dev>
In-Reply-To: <163@nixpkgs.nixlore.dev>
References: <163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163#issuecomment-9697581
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not having an ATI card, I can't really help here, but you could try if you have more luck with the proprietary driver (services.xserver.videoDriver = "ati_unfree"). Alternatively, as a workaround, you can try the VESA driver (services.xserver.videoDriver = "vesa").
