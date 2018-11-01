From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl: revert PR #49185
Date: Thu, 01 Nov 2018 20:08:06 +0000
Message-ID: <49611.c435169764@nixpkgs.nixlore.dev>
In-Reply-To: <49611@nixpkgs.nixlore.dev>
References: <49611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49611#issuecomment-435169764
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa can you please use `git revert -e efd3f8b57ff` instead to revert the original commit? The reference makes it easier to track changes.
