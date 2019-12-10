From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel/modules-closure.sh: fix the modules closure
Date: Tue, 10 Dec 2019 20:20:42 +0000
Message-ID: <66235.c564233108@nixpkgs.nixlore.dev>
In-Reply-To: <66235@nixpkgs.nixlore.dev>
References: <66235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66235#issuecomment-564233108
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second one 
> Also fixes a bug in the original implementation where the check for missing modules did not work as indended (the exit status of
modprobe was ignored due to a pipe).
