From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Thu, 27 Aug 2015 08:46:00 +0000
Message-ID: <4855.c135342913@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135342913
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor that doesn't change much the current state, you put everything in buildInputs instead of having two sets, but that's it.

@dezgeg it does, because `bison` will always be used as host dependency, and `glib` always as target dependency.
