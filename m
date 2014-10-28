From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hammer - new package
Date: Tue, 28 Oct 2014 10:06:57 +0000
Message-ID: <4694.c60733068@nixpkgs.nixlore.dev>
In-Reply-To: <4694@nixpkgs.nixlore.dev>
References: <4694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4694#issuecomment-60733068
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjmackenzie the problem then is probably scons discarding your `$PKG_CONFIG_PATH` env variable.
