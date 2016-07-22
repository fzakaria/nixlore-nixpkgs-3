From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: 4.4.29 -> 6.4.14
Date: Fri, 22 Jul 2016 12:11:08 +0000
Message-ID: <17165.c234527618@nixpkgs.nixlore.dev>
In-Reply-To: <17165@nixpkgs.nixlore.dev>
References: <17165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17165#issuecomment-234527618
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did this update yesterday and with current unstable-small, it builds even with the qtquick dependency. Though, it should be dropped anyway, if it's not necessary to build. Can somebody comment on why it was introduced and why it can be dropped now?
