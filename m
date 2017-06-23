From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac fails to build (doesn't finish 'Fill Info.plist')
Date: Fri, 23 Jun 2017 04:12:03 +0000
Message-ID: <26774.c310566517@nixpkgs.nixlore.dev>
In-Reply-To: <26774@nixpkgs.nixlore.dev>
References: <26774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26774#issuecomment-310566517
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I had the exact same issue previously. Basically it needs the info.plist to be available to work but because xcbuild runs all of the steps in a random order it will fail about 50% of the time.
