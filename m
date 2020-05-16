From: "jonaprieto" <jonaprieto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add agda-pkg
Date: Sat, 16 May 2020 23:47:24 +0000
Message-ID: <87897.c629720675@nixpkgs.nixlore.dev>
In-Reply-To: <87897@nixpkgs.nixlore.dev>
References: <87897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87897#issuecomment-629720675
X-GitHub-Login: jonaprieto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (the way I understand it is that the last version of every library is on the package index?)

Yes, at least the one the people use the most, i.e. the standard-library. For the other, it's a bit complicated. Some packages don't even  have a release or version on their source. So, the sha from the commit counts as the version on the database.
