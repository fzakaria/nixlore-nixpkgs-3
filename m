From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: fix symlink errors, add withPolkit option
Date: Fri, 23 Mar 2018 14:54:09 +0000
Message-ID: <37184.c375691041@nixpkgs.nixlore.dev>
In-Reply-To: <37184@nixpkgs.nixlore.dev>
References: <37184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37184#issuecomment-375691041
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to rebase after recent gnome changes on master. Don't understand why ofborg build failed on x86_64 after that. The build succeeds on my machine. From the derivation hash, it looks like ofborg is on a different (probably older) revision of master. Let's try again.
