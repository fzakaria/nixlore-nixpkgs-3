From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly importing ZFS pools, and nixos-generate-config perl-ness
Date: Fri, 19 Oct 2018 15:27:59 +0000
Message-ID: <42178.c431402047@nixpkgs.nixlore.dev>
In-Reply-To: <42178@nixpkgs.nixlore.dev>
References: <42178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42178#issuecomment-431402047
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcrben Real life got in the way. Suffice to say that I'm only just starting to look at it.

I don't really mind if it's Python, I just don't like Perl very much. :D

That said, thinking about rewriting the zfs-pool-import script in rust now. The shell scripting is getting over the top, and this is something that _has_ to work.
