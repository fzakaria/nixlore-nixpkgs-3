From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting buildMachines without distributedBuilds = true should throw an error
Date: Sat, 02 Mar 2019 19:36:39 +0000
Message-ID: <56593.c468952738@nixpkgs.nixlore.dev>
In-Reply-To: <56593@nixpkgs.nixlore.dev>
References: <56593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56593#issuecomment-468952738
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I am misunderstanding.
Doesn't it make sense to have a simple on/off switch for using the builders?
(e.g. if something goes wrong, you don't have to comment out all the builders)
