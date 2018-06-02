From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctags: fix source url
Date: Sat, 02 Jun 2018 17:21:25 +0000
Message-ID: <41382.c394103046@nixpkgs.nixlore.dev>
In-Reply-To: <41382@nixpkgs.nixlore.dev>
References: <41382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41382#issuecomment-394103046
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: just change the fetchsvn url to  
`url = "https://svn.code.sf.net/p/ctags/code/trunk";`
and r816 downloads and builds fine. No other changes required.
