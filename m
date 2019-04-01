From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-tests uefiUsb and uefiCdrom broken on master
Date: Mon, 01 Apr 2019 16:18:54 +0000
Message-ID: <58691.c478646432@nixpkgs.nixlore.dev>
In-Reply-To: <58691@nixpkgs.nixlore.dev>
References: <58691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58691#issuecomment-478646432
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb This does look like something that could be due to #57559 indeed. I've just pushed a revert of it, and will attempt to fix it sometime later, thank you for the notice! :)
