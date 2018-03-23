From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update systemd and unbreak staging
Date: Fri, 23 Mar 2018 09:17:29 +0000
Message-ID: <37647.c375589974@nixpkgs.nixlore.dev>
In-Reply-To: <37647@nixpkgs.nixlore.dev>
References: <37647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37647#issuecomment-375589974
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also if we don't want to change the behavior this late in the release cycle we can revert this one line specifically in 18.03 -- I've confirmed that it reverts names to the old (post-17.09) ones.
