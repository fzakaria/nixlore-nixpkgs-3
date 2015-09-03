From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.pathsToLink = [ "/share" ];
Date: Thu, 03 Sep 2015 09:17:47 +0000
Message-ID: <9622.c137388100@nixpkgs.nixlore.dev>
In-Reply-To: <9622@nixpkgs.nixlore.dev>
References: <9622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9622#issuecomment-137388100
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `share/applications` and `share/mime` is fine in my opinion. But adding the whole `/share` is not a good idea. GNOME has `/share` because I hadn't time to shrink it yet.
