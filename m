From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Fri, 01 Jan 2021 21:31:28 +0000
Message-ID: <85827.r560606722@nixpkgs.nixlore.dev>
In-Reply-To: <85827@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#pullrequestreview-560606722
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code wise LGTM, I can also build with with `nixpkgs-review` but it conflicts with nixpkgs PATH so I can't post the result.

Anyway, approving, but I didn't test it very much (did run `resholve --help` and it works). Probably someone with more context of how the package is supposed to work can check the functionality.

Don't forget to squash the commits before merging.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
