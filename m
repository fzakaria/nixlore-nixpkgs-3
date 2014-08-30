From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: package diagrams-rasterific and deps
Date: Sat, 30 Aug 2014 09:41:13 +0000
Message-ID: <3840.c53953832@nixpkgs.nixlore.dev>
In-Reply-To: <3840@nixpkgs.nixlore.dev>
References: <3840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3840#issuecomment-53953832
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I wasn't referring to the `doCheck`, I was referring to the fact that `fsnotify`'s expression used to have a lot of Darwin specific stuff which has now been removed. But that's good to know - thanks! It seems like the fsnotify changes have been moved out of here too.
