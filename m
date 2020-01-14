From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Tue, 14 Jan 2020 01:02:06 +0000
Message-ID: <77532.r342235922@nixpkgs.nixlore.dev>
In-Reply-To: <77532@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#pullrequestreview-342235922
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks a lot for improving this module! Unfortunately I fonud some issues that should be addressed first :) 

> des_key is only used for cookies apparently. So changing it only logs users out.

Not necessarily: I observed on my personal instance that I didn't get logged out, but I couldn't connect to the mailservers (and had to hit "Logout" manually).
