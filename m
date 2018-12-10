From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 0.18.0 -> 0.20.0
Date: Mon, 10 Dec 2018 13:25:32 +0000
Message-ID: <51748.c445814003@nixpkgs.nixlore.dev>
In-Reply-To: <51748@nixpkgs.nixlore.dev>
References: <51748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51748#issuecomment-445814003
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, hm, not a fan of deleting tests like these. Of course for a tool like bazel that takes half an hour to build, it’s infuriating if some ad-hoc tests fail at the very end.
