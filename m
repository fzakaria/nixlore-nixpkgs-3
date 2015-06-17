From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ~/.xprofile and ~/.xsession can be symbolic links
Date: Wed, 17 Jun 2015 16:38:12 +0000
Message-ID: <8370.c112871498@nixpkgs.nixlore.dev>
In-Reply-To: <8370@nixpkgs.nixlore.dev>
References: <8370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8370#issuecomment-112871498
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better `readlink -f` than `readlink` at this point.
