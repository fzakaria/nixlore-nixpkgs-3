From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: init at 6.0.0
Date: Tue, 18 Dec 2018 23:23:00 +0000
Message-ID: <34066.c448409695@nixpkgs.nixlore.dev>
In-Reply-To: <34066@nixpkgs.nixlore.dev>
References: <34066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34066#issuecomment-448409695
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pypy2 changes previously part of this PR have been merged as #40459. So now this is a straightforward addition of pypy3 as a minimally modified copy of pypy2. Can we merge it?

(I could rework it so that common packaging code between pypy2 and pypy3 is shared, but was previously directed not to, so I’m leaving it this way unless otherwise instructed.)
