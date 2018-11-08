From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Thu, 08 Nov 2018 13:14:55 +0000
Message-ID: <8451.c436989787@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-436989787
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it sounds like this issue was fixed between 17.03 and 17.09 (postgresql upgrades being blocked on `stateVersion`).

As a consequence, I guess it's time to close this issue?

Thank you for your feedback, @mherzl!
