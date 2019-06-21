From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Fri, 21 Jun 2019 11:26:39 +0000
Message-ID: <63532.c504392192@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-504392192
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest to postpone this refactor, because I think that the important task is to get a working bazel back in nixpkgs.

Yeah, but for that we need to turn the `installCheck` phase off completely. I just don’t want to have bazel builds that fail at the last possible moment anymore.
