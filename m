From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] only add existing directories to PATH
Date: Fri, 07 Jul 2017 15:58:57 +0000
Message-ID: <27216.c313722323@nixpkgs.nixlore.dev>
In-Reply-To: <27216@nixpkgs.nixlore.dev>
References: <27216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27216#issuecomment-313722323
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The consequence of this is that users need to relogin after a configuration change has been done by the administrator. In short, this is not just an improvement. 

I would like to see designs implemented which do not break the existing semantics. One such design is patching fish (there are not that many programs that work like fish regarding the PATH). There are other designs.
