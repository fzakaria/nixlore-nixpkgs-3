From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: Remove trailing dot
Date: Fri, 25 Oct 2019 16:11:09 +0000
Message-ID: <71985.c546416017@nixpkgs.nixlore.dev>
In-Reply-To: <71985@nixpkgs.nixlore.dev>
References: <71985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71985#issuecomment-546416017
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW when overriding a whole phase you should run the pre- and post- hooks. :p
(but don't make a PR just for that, it can be fixed at the next pkg update)
