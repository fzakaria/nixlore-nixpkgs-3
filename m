From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Fri, 22 Dec 2017 03:25:47 +0000
Message-ID: <6366.c353513603@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-353513603
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@postadelmaga, I was experiencing the same issue moments ago and it does seem to be caused by the KDE display scaling feature. It is an upstream issue with a recent fix which has not made it to a release yet: https://bugs.kde.org/show_bug.cgi?id=362856
