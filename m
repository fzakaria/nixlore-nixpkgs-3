From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.0 -> 1.1
Date: Thu, 24 Oct 2019 10:01:54 +0000
Message-ID: <71612.c545845184@nixpkgs.nixlore.dev>
In-Reply-To: <71612@nixpkgs.nixlore.dev>
References: <71612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71612#issuecomment-545845184
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, found it. We were already skipping the extraction step on darwin, but the new shebang test runs it manually.

Adding commit …
