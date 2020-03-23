From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Mon, 23 Mar 2020 08:13:19 +0000
Message-ID: <82939.c602446440@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-602446440
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is OK to use unstable versions for Linphone, but as I remember one of these packages had an external reverse-dependency in Nixpkgs that should probably still get a stable version. Having two versions with a comment about the latest release of Linphone sounds fine, though.

Re: vendored minizip — well, how long does minizip take to build… on another note, maybe now minizip is too old for some dependency of Linphone?
