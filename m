From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: remove
Date: Wed, 11 Sep 2019 14:07:34 +0000
Message-ID: <68469.c530397055@nixpkgs.nixlore.dev>
In-Reply-To: <68469@nixpkgs.nixlore.dev>
References: <68469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68469#issuecomment-530397055
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of removing it I would throw an error with basically your description if somebody tries to build the attribute.
