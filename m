From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Mon, 27 Jan 2025 09:17:46 +0000
Message-ID: <26400.c2615216140@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2615216140
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct! I didn't read that one before, sorry.

But yes, the basic common idea is to avoid rebuilding when build inputs don't change, but still keep re-running tests (only) when runtime or test inputs change.
