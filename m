From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.8.7 -> 1.8.8
Date: Sat, 25 Apr 2020 21:29:09 +0000
Message-ID: <85485.c619443162@nixpkgs.nixlore.dev>
In-Reply-To: <85485@nixpkgs.nixlore.dev>
References: <85485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85485#issuecomment-619443162
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee btw is there a specific reason you merge PRs manually? That's a bit confusing as GitHub shows them as closed instead of merged.

If you just want to avoid the extra merge commit you can use "Squash and merge" (assuming only one commit) or "Rebase and merge" (though I didn't try that one yet). Alternatively it should work if you **first** update your branch and then push to `NixOS:master`.
