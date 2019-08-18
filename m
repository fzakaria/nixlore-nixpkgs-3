From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: add generic builder and kops stable versions
Date: Sun, 18 Aug 2019 13:12:16 +0000
Message-ID: <66496.c522320995@nixpkgs.nixlore.dev>
In-Reply-To: <66496@nixpkgs.nixlore.dev>
References: <66496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-522320995
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So old versions did not build, due to go-1_12 being used, but i think it's more than ok to have last 5 versions. @yurrriq @worldofpeace are you ok with changes? for explanation take a look here: https://github.com/NixOS/nixpkgs/pull/66496#issuecomment-522314240 I will do a rebase then and join some commits.
