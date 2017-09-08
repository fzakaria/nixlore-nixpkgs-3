From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displayManager.job.logsXsession does not work like expected
Date: Fri, 08 Sep 2017 14:38:44 +0000
Message-ID: <29106.c328120943@nixpkgs.nixlore.dev>
In-Reply-To: <29106@nixpkgs.nixlore.dev>
References: <29106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29106#issuecomment-328120943
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love to help fixing this problem, but I don't know what is the right approach, because simply fixing the conditon would end in breaking backwards compatibility.
To preserve backwards compatibility we could introduce a new option that defaults to the inverted value of `logsXsession` and mark the old option as deprecated.
What do you guys say? Just the opinion of a neebie..
