From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated fcgiwrap's systemd unit to match upstream version.
Date: Wed, 18 Feb 2015 19:00:36 +0000
Message-ID: <6440.c74924933@nixpkgs.nixlore.dev>
In-Reply-To: <6440@nixpkgs.nixlore.dev>
References: <6440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6440#issuecomment-74924933
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a big regression, as you might have nginx on the host, and fcgiwrap on containers. I use it on my server this way, in fact.
