From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 05 Apr 2014 23:14:58 +0000
Message-ID: <1119.c39653813@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39653813
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy The program runs, yes. The configuration requirements are now documented in this thread, so I believe we can close this issue.

Once problem is a piece of the functionality of virt-manager wasn't working for me - I was unable to create an LXC container/VM with it. It seems a commit was merged to master today which is related to LXC support in NixOS, so the unstable channel might have that tomorrow. I'll try again tomorrow to check the status of LXC in virt-manager. I'll post to this thread what I find (closed or not).
