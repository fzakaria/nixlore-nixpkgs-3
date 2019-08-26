From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hp-setup does not work (GPG command not found)
Date: Mon, 26 Aug 2019 18:59:45 +0000
Message-ID: <20892.c524986117@nixpkgs.nixlore.dev>
In-Reply-To: <20892@nixpkgs.nixlore.dev>
References: <20892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20892#issuecomment-524986117
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since given up on this issue (I still have the same printer, but I just use a different OS for printing on it).

I think the main problem is that the hp utilities ship with their own shell scripts that break in a NixOS setting. I am not sure how this would be solved.

Feel free to close.
