From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: remove $out/bin/__pycache__ in fixup phase
Date: Sun, 29 Oct 2017 08:00:18 +0000
Message-ID: <30915.c340244370@nixpkgs.nixlore.dev>
In-Reply-To: <30915@nixpkgs.nixlore.dev>
References: <30915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30915#issuecomment-340244370
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the env var approach should be fine as there are different abstractions for libraries and applications (`buildPythonPackage` and `buildPythonApplication`).
