From: "behlendorf" <behlendorf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 0.6.5.2 -> 0.6.5.3
Date: Sun, 18 Oct 2015 17:15:03 +0000
Message-ID: <10407.c149031326@nixpkgs.nixlore.dev>
In-Reply-To: <10407@nixpkgs.nixlore.dev>
References: <10407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10407#issuecomment-149031326
X-GitHub-Login: behlendorf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you'll probably want to track the -release branch which is maintained @nedbass.  It will get updated for critical bug fixes and support for the latest kernels.  As always we'll keep the master is good shape but it will get the larger more disruptive changes first so there's more potential something will be overlooked.
