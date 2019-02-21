From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.1.1 -> 1.2.0
Date: Thu, 21 Feb 2019 12:46:16 +0000
Message-ID: <55951.r206284351@nixpkgs.nixlore.dev>
In-Reply-To: <55951@nixpkgs.nixlore.dev>
References: <55951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55951#pullrequestreview-206284351
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but https://github.com/NixOS/nixpkgs/pull/55951/checks?check_run_id=66198611 indicates that `mlgmpidl` fails to build on `aarch64-linux`. Ideally we should restrict evaluation of that in a new PR.

Otherwise, feel free to merge, or I'll do it soon.

Reviewed-by: thoughtpolice <thoughtpolice@users.noreply.github.com>
