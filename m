From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdk-pixbuf setup hook writes to $out
Date: Fri, 04 Apr 2014 14:57:48 +0000
Message-ID: <2115.c39573882@nixpkgs.nixlore.dev>
In-Reply-To: <2115@nixpkgs.nixlore.dev>
References: <2115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2115#issuecomment-39573882
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a problem with preFixupPhase, however... I don't have the $1. That means I have to assume there's a variable named gdk-pixbuf and librsvg in the environment. So I prefer sticking with the current solution plus checking whether $out is a directory.
