From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 10:06:55 +0000
Message-ID: <34642.c363373448@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-363373448
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if it needs a database, then you can set `doCheck = false`. But don't forget to add a comment with the reason.
