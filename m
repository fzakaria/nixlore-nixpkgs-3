From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: disable flakey memory tests
Date: Sun, 27 Oct 2019 22:53:19 +0000
Message-ID: <72039.c546743446@nixpkgs.nixlore.dev>
In-Reply-To: <72039@nixpkgs.nixlore.dev>
References: <72039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72039#issuecomment-546743446
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I get that. My point is that those non-deterministic issues aren't solved by the current changes because they occur in other tests as well.
