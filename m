From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 04 Apr 2020 10:31:39 +0000
Message-ID: <84243.c609008724@nixpkgs.nixlore.dev>
In-Reply-To: <84243@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#issuecomment-609008724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From some reason @GrahamcOfBorg had issues with the attempt to split the outputs - hence all the force-pushes. I removed the `outputs = [];` line, since it's not too bad if all files will be in `$out`.
