From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting buildMachines without distributedBuilds = true should throw an error
Date: Sat, 02 Mar 2019 23:23:01 +0000
Message-ID: <56593.c468970107@nixpkgs.nixlore.dev>
In-Reply-To: <56593@nixpkgs.nixlore.dev>
References: <56593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56593#issuecomment-468970107
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that if that change is made we lose the ability to use the module to specify build machines but only enable them when wished by setting the builders parameter to that file.
