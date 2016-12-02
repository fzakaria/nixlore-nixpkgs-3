From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.crashDump.enable = true; broken
Date: Fri, 02 Dec 2016 01:40:42 +0000
Message-ID: <20796.c264350044@nixpkgs.nixlore.dev>
In-Reply-To: <20796@nixpkgs.nixlore.dev>
References: <20796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20796#issuecomment-264350044
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=1236456

it looks to be related to the kexectools: https://gist.github.com/cleverca22/48c4254508ecc10c213e97c2dd8f9502#file-gistfile2-patch loaded the kernel, now to investigate why "kexec -e" just shut the machine off
