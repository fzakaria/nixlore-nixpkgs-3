From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please create a new repository nixpkgs-draft for imperfect packages
Date: Tue, 20 Aug 2019 10:36:52 +0000
Message-ID: <67026.c522956571@nixpkgs.nixlore.dev>
In-Reply-To: <67026@nixpkgs.nixlore.dev>
References: <67026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67026#issuecomment-522956571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to me that this serves as a replacement for AUR- packages that will never be in official Nixpkgs repository are enumerated there.

I do not see why packages from NUR, when mature enough, could not be promoted to nixpkgs. I believe they do that in Arch land too.

> it was for other volunteers... Maintainers are already overburdened as I see...

People who volunteer are usually overburdened too, as there is so much work to volunteer for.

-----

I personally do the following: I open a draft PR, and when I lose interest, I close it and invite others to take over if they feel like it, in a comment. That way people can find that someone already attempted to package it and can decide to continue from there. Maybe we should add a new tag `9.needs: takeover` to make them even easier to find.
