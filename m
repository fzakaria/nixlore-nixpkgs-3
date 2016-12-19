From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit broken on master and on stable
Date: Mon, 19 Dec 2016 15:06:58 +0000
Message-ID: <21186.c267986794@nixpkgs.nixlore.dev>
In-Reply-To: <21186@nixpkgs.nixlore.dev>
References: <21186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21186#issuecomment-267986794
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The metasploit-framework package is out of date and should be updated to 4.x
See PR #16256 for that. It seems a bit of work is needed to properly package all the required rubygems.
