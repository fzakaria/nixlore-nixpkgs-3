From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almonds: init at 2015-12-27
Date: Mon, 22 Jan 2018 23:30:36 +0000
Message-ID: <34169.c359610191@nixpkgs.nixlore.dev>
In-Reply-To: <34169@nixpkgs.nixlore.dev>
References: <34169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34169#issuecomment-359610191
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's no license, I'd say we don't have any freedom with regards to using the code. So it is unfree.
I would explicitly set `license = licenses.unfree` and add a comment that the license is missing.
Maybe you can also file an issue upstream.
