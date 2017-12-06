From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check meta, treewide
Date: Wed, 06 Dec 2017 23:52:28 +0000
Message-ID: <32365.c349814218@nixpkgs.nixlore.dev>
In-Reply-To: <32365@nixpkgs.nixlore.dev>
References: <32365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32365#issuecomment-349814218
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I were you I would squash 374eba46ee9488e242b0dae5cec163bcc8cf27bf
and ba940713764d43bb3f735d4c74fbc5162e83726a (they LGTM) and cherry-pick
the result to master and 17.09 as soon as possible. The leftover diff
would get much smaller and users which don't really care about the
frameworkization part (e.g. me) would instantly get happy.
