From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Get rid of newStdcpp option, always on
Date: Wed, 27 Sep 2017 00:32:48 +0000
Message-ID: <29180.c332374241@nixpkgs.nixlore.dev>
In-Reply-To: <29180@nixpkgs.nixlore.dev>
References: <29180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29180#issuecomment-332374241
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks backwards compatibility for all people that used this in their config: https://github.com/NixOS/nixpkgs/blob/master/doc/package-notes.xml#L478-L507. This section should probably be removed and a new entry be added to note that this is no longer necessary.
