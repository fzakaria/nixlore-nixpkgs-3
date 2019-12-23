From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afl: 2.52b -> 2.56b
Date: Mon, 23 Dec 2019 19:38:43 +0000
Message-ID: <76138.r335987928@nixpkgs.nixlore.dev>
In-Reply-To: <76138@nixpkgs.nixlore.dev>
References: <76138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76138#pullrequestreview-335987928
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested compiling a program with `afl-gcc` and then fuzzing it with `afl-fuzz`, it appears to work fine.

Reviewed-by: ruuda <ruuda@users.noreply.github.com>
