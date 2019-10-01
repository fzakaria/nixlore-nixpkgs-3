From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Tue, 01 Oct 2019 02:41:41 +0000
Message-ID: <70142.c536834918@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-536834918
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the only thing that could be "some dbus thing was down" would probably be accountsservice.

Anything funny going on in the files at `/var/lib/AccountsService/users`, for example `SystemAccount=True`?
