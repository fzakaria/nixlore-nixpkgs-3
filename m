From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Sat, 05 Apr 2014 20:04:07 +0000
Message-ID: <2115.c39649331@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-39649331
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's still not enough for gdk-pixbuf though, checking whether it's a directory and it's writable is necessary, isn't it?
