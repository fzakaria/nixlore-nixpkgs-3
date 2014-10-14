From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: aspell doesn't work
Date: Tue, 14 Oct 2014 13:38:39 +0000
Message-ID: <4521.c59044279@nixpkgs.nixlore.dev>
In-Reply-To: <4521@nixpkgs.nixlore.dev>
References: <4521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4521#issuecomment-59044279
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's normal. We could change the builder to grep out this message but then you wouldn't know something wasn't stripped that you would expect to be stripped. Right?
