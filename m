From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service dhparams-init fails
Date: Tue, 07 Mar 2017 07:32:48 +0000
Message-ID: <23508.c284644181@nixpkgs.nixlore.dev>
In-Reply-To: <23508@nixpkgs.nixlore.dev>
References: <23508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23508#issuecomment-284644181
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also getting this issue having switched to the 17.03 beta channel. I have no services that require a dhparam on the machine from what I can see. It just fails on attempting to delete `/var/lib` which is a bit scary.

EDIT: I am not having this issue on a different machine, the primary difference between them is that the machine it is happening on has a partition mounted on `/var/lib`.
