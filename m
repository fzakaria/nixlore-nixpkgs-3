From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-buildtools: 0.22.0 -> 0.26.0
Date: Fri, 28 Jun 2019 14:07:58 +0000
Message-ID: <63856.c506747282@nixpkgs.nixlore.dev>
In-Reply-To: <63856@nixpkgs.nixlore.dev>
References: <63856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63856#issuecomment-506747282
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@uri-canva `buildTools` is not a go package, but uses bazel. It’s not really clear to me how the dependencies should be updated.
