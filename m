From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Tue, 20 Mar 2018 09:22:11 +0000
Message-ID: <37118.c374528231@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-374528231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's strange. Maybe @FRidh can help.

Yeah, you're right. Didn't think about the recursion. You could do something like taking `python2` as argument instead of `python`.
