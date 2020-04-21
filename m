From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: Allow the update script to target non-latest versions
Date: Tue, 21 Apr 2020 12:35:19 +0000
Message-ID: <85278.c617151774@nixpkgs.nixlore.dev>
In-Reply-To: <85278@nixpkgs.nixlore.dev>
References: <85278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85278#issuecomment-617151774
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick FYI: This worked as expected with `$1` but broke the default case, I pushed a fix in 666042141ed2039fdb136ccc89ca1aff6a495ec4 (I hope no one minds the HTTPS change).

Note: This isn't a big deal at all, but I like to drop a comment on the PR in such cases as an FYI and to better track fixes ;)
