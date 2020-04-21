From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3[7,8]Packages.scipy fails to build on master
Date: Tue, 21 Apr 2020 00:31:29 +0000
Message-ID: <85637.c616880201@nixpkgs.nixlore.dev>
In-Reply-To: <85637@nixpkgs.nixlore.dev>
References: <85637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85637#issuecomment-616880201
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's being addressed in #85636 @veprbl @adegomme. Thanks for comments, mostly wanted to figure out what was going on for my own reference b/c I was having trouble building after rebasing off master. 
FWIW, rebasing off 3fe18a5b4ec0d56bed8ceab1daa32e54ba5484dd (vs master) should work for anyone who finds this thread.
