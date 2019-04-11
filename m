From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Script created by writeScript run at build time
Date: Thu, 11 Apr 2019 16:05:55 +0000
Message-ID: <59299.c482177677@nixpkgs.nixlore.dev>
In-Reply-To: <59299@nixpkgs.nixlore.dev>
References: <59299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59299#issuecomment-482177677
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~It's not ran~ It should not be ran. `writeScriptBin` has a `checkPhase` where it checks the script (`bash -n yourscript`).
