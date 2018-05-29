From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Tue, 29 May 2018 21:59:42 +0000
Message-ID: <41034.c392959997@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-392959997
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting 75cfbdf3 does not solve the issue.
