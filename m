From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Owncloud webdav issue
Date: Mon, 04 Apr 2016 04:04:04 +0000
Message-ID: <12087.c205126929@nixpkgs.nixlore.dev>
In-Reply-To: <12087@nixpkgs.nixlore.dev>
References: <12087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12087#issuecomment-205126929
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said above webdav is broken. (Not sure why). I checked the owncloud changelogs and nothing is mentionned about it. I had a theory that owncloud uses libcurl to set itself up and since it's packaged for fedora/centos it doesn't list it as a dependency but I have had no time to check if that was it or not.
