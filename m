From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi fails to load firmware on stable kernel (5.4) and latest (5.6)
Date: Mon, 20 Apr 2020 09:24:55 +0000
Message-ID: <85377.c616424682@nixpkgs.nixlore.dev>
In-Reply-To: <85377@nixpkgs.nixlore.dev>
References: <85377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85377#issuecomment-616424682
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem, and I fixed it by setting `hardware.enableRedistributableFirmware = true;`.
