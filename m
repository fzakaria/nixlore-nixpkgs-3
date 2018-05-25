From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox: libgcc_s.so.1 must be installed for pthread_cancel to work.
Date: Fri, 25 May 2018 01:26:33 +0000
Message-ID: <41034.c391913732@nixpkgs.nixlore.dev>
In-Reply-To: <41034@nixpkgs.nixlore.dev>
References: <41034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41034#issuecomment-391913732
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rm -rf ~/.dropbox-dist` resolved this issue.
