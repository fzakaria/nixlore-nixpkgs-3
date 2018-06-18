From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package & NixOS module for journaldriver
Date: Mon, 18 Jun 2018 18:06:49 +0000
Message-ID: <42134.c398144250@nixpkgs.nixlore.dev>
In-Reply-To: <42134@nixpkgs.nixlore.dev>
References: <42134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42134#issuecomment-398144250
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the network targets: I read up on that a bit before making the change and according to [this article](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/), the `-online` target should be the correct one.
