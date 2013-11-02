From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Sat, 02 Nov 2013 11:13:19 +0000
Message-ID: <1157.c27619891@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27619891
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please verify that the error is gone after applying [this patch](https://github.com/peti/nixpkgs/commit/da09c4043a53e351f2956912008f0737423d0e91.patch) to your local copy of Nixpkgs?
