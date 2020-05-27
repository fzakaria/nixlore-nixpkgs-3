From: "zookatron" <zookatron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: 1116 -> 2020; sublime-merge-dev: 1115 -> 2011
Date: Wed, 27 May 2020 16:24:08 +0000
Message-ID: <88952.c634779919@nixpkgs.nixlore.dev>
In-Reply-To: <88952@nixpkgs.nixlore.dev>
References: <88952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88952#issuecomment-634779919
X-GitHub-Login: zookatron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the new version through various tests on my machine and these changes look good to go! Thanks for the pull request, @victorluft .

Not that big of a deal, but is there any reason why [the new libGL inclusion here](https://github.com/NixOS/nixpkgs/pull/88952/commits/6fa1ca2631b6a9ca0a82d68b1ad5f8768f191191#diff-db31abc09e70bc1c9c18be5b45b0d43eR43) needs to be conditional...? Is it really likely that the version is ever going to be < 2000 after this is merged in? Even if it was it doesn't seem like it would cause a problem to have libGL included anyway?
