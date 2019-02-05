From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskel: error build package insert-ordered-containers and uri-bytestring
Date: Tue, 05 Feb 2019 17:09:35 +0000
Message-ID: <53067.c460720927@nixpkgs.nixlore.dev>
In-Reply-To: <53067@nixpkgs.nixlore.dev>
References: <53067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53067#issuecomment-460720927
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that #55108 was merged with a similar problem, it even seems to be from the same author with the policy of not pushing fixed test dependencies constraints. So it would seem that this library should be jailbroken until a new version is published.

I'll try to put a PR together for this fix in the next couple days but if someone wants to do it sooner, by all means. I'm not yet well versed in testing custom changes like that, been reading up though.
