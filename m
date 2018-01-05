From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Fri, 05 Jan 2018 16:09:39 +0000
Message-ID: <33442.c355593234@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-355593234
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It provides a notification (at least in plasma) through the notifications systems, but the wording of it is along the lines of `sshfs failed to start` which doesn't imply that sshfs is missing. I think it's confusing enough that adding it as a dependency is reasonable.

There are other issues about getting this program to work neatly (the whole firewall thing, but that's a hornet's nest). I'll test the above PR when I get a chance, but if anyone else wants to test it first be my guest.
