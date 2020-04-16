From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_latest: 2.1.0 -> 3.0.0
Date: Thu, 16 Apr 2020 18:57:10 +0000
Message-ID: <85356.c614836222@nixpkgs.nixlore.dev>
In-Reply-To: <85356@nixpkgs.nixlore.dev>
References: <85356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85356#issuecomment-614836222
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes Bazel 2, which I don't think is what we want. I think a separate commit introducing Bazel 3 (`bazel_3: init at 3.00`) is in order, without changing the default.
