From: "DonManley" <DonManley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X won't start with Nvidia or Nouveau drivers on GTX 860M
Date: Tue, 29 Nov 2016 23:21:28 +0000
Message-ID: <7696.c263732524@nixpkgs.nixlore.dev>
In-Reply-To: <7696@nixpkgs.nixlore.dev>
References: <7696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7696#issuecomment-263732524
X-GitHub-Login: DonManley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yamafaktory Holy Bajesus! That was a fast reply and everything works perfectly. Thanks!
So, the solution is to also add `intel` like `services.xserver.videoDrivers = [ "intel" "nvidea" ]`.
