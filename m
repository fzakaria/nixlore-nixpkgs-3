From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add gzip and gnutar to default bazel-bash tools.
Date: Tue, 22 Jan 2019 13:51:17 +0000
Message-ID: <54459.c456405952@nixpkgs.nixlore.dev>
In-Reply-To: <54459@nixpkgs.nixlore.dev>
References: <54459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54459#issuecomment-456405952
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > By the way, why are these tests in passthru? Are they executed by some integration tool?

> I'm not sure why they're there or how they're executed. Lets ask the people who wrote them. 

See https://github.com/NixOS/nixpkgs/pull/44439 .

To the best of my understanding (Profpatsch wrote the test), they are evaluated by ofborg ( https://github.com/NixOS/nixpkgs/pull/53988#issuecomment-454484892 ).
