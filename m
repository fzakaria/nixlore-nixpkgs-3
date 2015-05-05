From: "vr2262" <vr2262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 05 May 2015 21:30:30 +0000
Message-ID: <7696.c99228955@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-99228955
X-GitHub-Login: vr2262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for what it's worth, I changed to `services.xserver.videoDrivers = [ "nouveau" ];` and encountered the same error: `(EE) No devices detected.` ... `(EE) no screens found`.
