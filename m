From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to install
Date: Mon, 23 Apr 2018 05:09:54 +0000
Message-ID: <34508.c383455836@nixpkgs.nixlore.dev>
In-Reply-To: <34508@nixpkgs.nixlore.dev>
References: <34508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34508#issuecomment-383455836
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a follow up, setting boot.loader.efi.canTouchEfiVariables to false (I had mine as true) fixed the installation issue and then once NixOS has been installed you can set it back to true.

@sondr3 thanks, that allowed me to install 18.03
