From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscroll: init at 2.19.2
Date: Thu, 17 Oct 2019 14:12:08 +0000
Message-ID: <71257.c543193804@nixpkgs.nixlore.dev>
In-Reply-To: <71257@nixpkgs.nixlore.dev>
References: <71257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71257#issuecomment-543193804
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your feedback.

I had some problems with the upstream tests. The `demo` tests are relying on pyTMX, which is still in proceeding in #71258, and the small unit tests were not updated with the rest of the code and are breaking.
Thus, I have not changed the `src` because the tests are currently useless.
