From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove types.functionTo
Date: Sun, 07 Sep 2014 11:36:08 +0000
Message-ID: <3866.c54744268@nixpkgs.nixlore.dev>
In-Reply-To: <3866@nixpkgs.nixlore.dev>
References: <3866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3866#issuecomment-54744268
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I disagree that functions are not trivial or hard to document but I do agree that in this particular scenario your solution works better and if it's the only scenario that uses functionTo then it should be fine to remove.

It does make me think whether there are no places where a function makes more sense than whatever it is currently using.

Just my 2 cents of course.
