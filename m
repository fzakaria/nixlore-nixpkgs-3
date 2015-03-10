From: "oconnorr" <oconnorr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use mktemp to create temporary files to hold ssh host keys and authorized keys
Date: Tue, 10 Mar 2015 13:47:43 +0000
Message-ID: <6732.c78055495@nixpkgs.nixlore.dev>
In-Reply-To: <6732@nixpkgs.nixlore.dev>
References: <6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6732#issuecomment-78055495
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to put the files into /root instead, but I still don't get the problem with using /tmp.  These temporary files are only accessible by root both because of the umask 077.
