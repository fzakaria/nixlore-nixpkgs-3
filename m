From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python script packaged with (python3.withPackages ...) as build input not working on Darwin (shebang issue?)
Date: Thu, 25 Jul 2019 09:40:49 +0000
Message-ID: <65351.c514974934@nixpkgs.nixlore.dev>
In-Reply-To: <65351@nixpkgs.nixlore.dev>
References: <65351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65351#issuecomment-514974934
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you used `echo "#!/usr/bin/env python" >> $out/bin/py-test` does it still fail?

If you're hitting the character limit, then this is one solution. 

Possibly related article as to why this works on linux here https://lwn.net/Articles/779997/
