From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: pass jdk11_headless to --server_javabase
Date: Tue, 26 Nov 2019 18:47:42 +0000
Message-ID: <74279.r323206682@nixpkgs.nixlore.dev>
In-Reply-To: <74279@nixpkgs.nixlore.dev>
References: <74279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74279#pullrequestreview-323206682
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

What's interesting is that this change does not trigger a rebuild on Mac. It does trigger a rebuild on Linux. Unsure why.

Bazel works correctly though!

Reviewed-by: kalbasit <kalbasit@users.noreply.github.com>
