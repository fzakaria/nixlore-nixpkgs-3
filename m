From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk-2.20: build broken on hydra
Date: Thu, 29 Mar 2018 13:23:03 +0000
Message-ID: <37878.c377233401@nixpkgs.nixlore.dev>
In-Reply-To: <37878@nixpkgs.nixlore.dev>
References: <37878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37878#issuecomment-377233401
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly _lowering_ parallelism is what seems to trigger the issue for me. If I build with all cores (8) it seems to get past that part of the build all the time, I'm yet to see it succeed when building with a single core.
