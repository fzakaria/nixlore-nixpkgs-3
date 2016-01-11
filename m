From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.acd_cli not installable
Date: Mon, 11 Jan 2016 18:50:07 +0000
Message-ID: <12294.c170650507@nixpkgs.nixlore.dev>
In-Reply-To: <12294@nixpkgs.nixlore.dev>
References: <12294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12294#issuecomment-170650507
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just gave it a quick try. You need to indeed change the `sqlalchemy` version. Furthermore, since `httpretty` is outdated (version in nixpgks doesn't support 3.x) you need to update that package as well. That's were I stopped.
