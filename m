From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite update broke pythonPackages.sqlalchemy[7-9]
Date: Mon, 21 Mar 2016 09:13:38 +0000
Message-ID: <14026.c199185919@nixpkgs.nixlore.dev>
In-Reply-To: <14026@nixpkgs.nixlore.dev>
References: <14026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14026#issuecomment-199185919
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is the preferred way to go. I began that but did not finish it yet, and it impacts some important parts (it causes xen to fail) I would prefer not to break because of unsufficient testing from me. This is in progress but could require some time to complete.
