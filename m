From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Sat, 05 Apr 2014 17:57:47 +0000
Message-ID: <1455.c39645759@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-39645759
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It must be said, however, that caches like icons & co are different, and they have to be addressed in the future to avoid a lot of disk lookups (just do a trace and you'll see how many disk lookups for each xdg dir are done). The current situation is suboptimal imho.
