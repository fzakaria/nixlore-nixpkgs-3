From: "skyvine" <skyvine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Tue, 07 Mar 2017 18:41:56 +0000
Message-ID: <23562.c284816188@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-284816188
X-GitHub-Login: skyvine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm getting the same behavior as @bjornfor. When I launch it with `nix-shell -p qtcreator qt5Full` it works fine for a normal project. If I try to make a `Qt Quick Controls 2` application then no kits are available for selection and I am unable to advance the GUI. If I try to make a `Qt Qick Controls` application then it appears to work fine (again, using all of the default options in the GUI with the Desktop kit and running with no changes to code).
