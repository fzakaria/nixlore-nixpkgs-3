From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bazel: 0.26.1 -> 0.27.0
Date: Mon, 24 Jun 2019 08:34:32 +0000
Message-ID: <63532.c504914209@nixpkgs.nixlore.dev>
In-Reply-To: <63532@nixpkgs.nixlore.dev>
References: <63532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63532#issuecomment-504914209
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @guibou can you also include a Java test, similar to the existing Python test? Having a test will ensure Bazel will not be updated broken again.

@kalbasit There is already a java test, it was in the disabled (but now re-enabled) `checkPhase`. It is simple, but it shows the `ijar` issue we previously had.
