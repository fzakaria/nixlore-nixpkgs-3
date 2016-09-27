From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libui: adds missing pkg-config file and headers
Date: Tue, 27 Sep 2016 13:16:19 +0000
Message-ID: <17173.c249861486@nixpkgs.nixlore.dev>
In-Reply-To: <17173@nixpkgs.nixlore.dev>
References: <17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17173#issuecomment-249861486
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @andlabs!

Sorry for adding noise to your issue tracker, I wasn't aware the GitHub made references in other projects when linking to issues.

IMO, the pkg-config file shouldn't be added in the project source code, it should be added in the distro specific package. The pkg-config file contains absolute paths to the library headers and shared library, which can be different depending on what distro is being used.

That's why I added the pkg-config file here in the NixOS package, instead of creating a PR in your project.

Well, that's my 2 cents! Good luck with your cool project :smiley:
