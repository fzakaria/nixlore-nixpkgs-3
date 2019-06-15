From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-specific systemd patch makes tmpfiles.d unreliable
Date: Sat, 15 Jun 2019 13:36:20 +0000
Message-ID: <47550.c502367580@nixpkgs.nixlore.dev>
In-Reply-To: <47550@nixpkgs.nixlore.dev>
References: <47550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47550#issuecomment-502367580
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jameysharp systemd 242 was merged to master, with patches mentioned in the OP reverted. `deployment.autoLuks` is discussed in https://github.com/NixOS/nixpkgs/issues/62211, but I guess the original issue here is fixed :tada:
