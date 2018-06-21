From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix null deps in ghcWithHoogle
Date: Thu, 21 Jun 2018 22:03:45 +0000
Message-ID: <42349.r131009924@nixpkgs.nixlore.dev>
In-Reply-To: <42349@nixpkgs.nixlore.dev>
References: <42349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42349#pullrequestreview-131009924
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me! I wish builtins.concatMapStringsSep would just support having null values but these workarounds are not too bad.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
