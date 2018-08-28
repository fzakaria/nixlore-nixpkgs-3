From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Small nginx tweaks
Date: Tue, 28 Aug 2018 09:24:55 +0000
Message-ID: <45659.c416514200@nixpkgs.nixlore.dev>
In-Reply-To: <45659@nixpkgs.nixlore.dev>
References: <45659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45659#issuecomment-416514200
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reduce gzip compression in recommended settings (see commit message for details)

In my opinion, the justification should be in a comment instead of a commit message.

After the code has moved around a lot, it's difficult to find out the original reason why some value was set to some default if it's in commit messages.
