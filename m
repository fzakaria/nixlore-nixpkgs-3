From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 15:50:05 +0000
Message-ID: <12132.c171338582@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171338582
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am guessing I should try and propagate libxcb and or pam?

I would try @abbradar's suggestion first. What you suggest is unlikely to help. Propagating dependencies just makes them available at runtime; however, libxcb doesn't provide any runtime features as far as I know, and pam is already installed system-wide.
