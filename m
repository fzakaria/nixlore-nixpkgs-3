From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security-wrappers: default owner/group
Date: Sat, 18 Sep 2021 17:58:02 +0000
Message-ID: <23217.c922347638@nixpkgs.nixlore.dev>
In-Reply-To: <23217@nixpkgs.nixlore.dev>
References: <23217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23217#issuecomment-922347638
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/126289 the default values are gone: so, no more surprising wrappers. It's now necessary to specify wether the wrapper is setuid/setgid, the owner and group.
