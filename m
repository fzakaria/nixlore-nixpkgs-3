From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] metasploit: 4.16.1 -> 5.0.1
Date: Sun, 10 Mar 2019 22:47:34 +0000
Message-ID: <54405.c471362046@nixpkgs.nixlore.dev>
In-Reply-To: <54405@nixpkgs.nixlore.dev>
References: <54405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54405#issuecomment-471362046
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash has changed again. I saved the derivation from before, and indeed, the contents of the `.git` folder change. So it is leaving git metadata behind in the folder that it probably shouldn't.
