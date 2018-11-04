From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sun, 04 Nov 2018 16:29:23 +0000
Message-ID: <42434.c435683948@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-435683948
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reading of the linked issue is that it states that the files should **not** be linked to `/run/current-system/sw/lib/systemd/user`.

And I think `home-manager` provides an equivalent of `systemd.packages`, which handles the question at the user level, and thus that this issue is exactly a duplicate of #19110.

Now, you may disagree with the outcome of the discussions in #19110, but then I'd think your best chance to get something changed is to close this take the question there :)
