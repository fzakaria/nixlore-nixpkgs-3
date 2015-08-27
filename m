From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdelibs has propagated dependency on cmake, automoc
Date: Thu, 27 Aug 2015 16:54:49 +0000
Message-ID: <9478.c135491992@nixpkgs.nixlore.dev>
In-Reply-To: <9478@nixpkgs.nixlore.dev>
References: <9478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9478#issuecomment-135491992
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `cmake` can be added to `buildInputs` by the `kdePackage` function, since I guess every KDE package requires cmake.
