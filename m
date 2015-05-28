From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 20:07:02 +0000
Message-ID: <8042.c106582454@nixpkgs.nixlore.dev>
In-Reply-To: <8042@nixpkgs.nixlore.dev>
References: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042#issuecomment-106582454
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Case in point: in the current master, after #8023 got merged, 3.4.1 will work on OS X, while 3.5.0 will not. Literally the only difference between the two files (up until now) is the version and sha.
