From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/scripts/update-python-libraries: support fetchFromGitHub
Date: Sun, 27 May 2018 19:40:04 +0000
Message-ID: <41149.c392360881@nixpkgs.nixlore.dev>
In-Reply-To: <41149@nixpkgs.nixlore.dev>
References: <41149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41149#issuecomment-392360881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding releases vs tags, there are very difficult cases. E.g., mail-parser has some versions as releases, but some only as tags: https://github.com/SpamScope/mail-parser/releases
However, it's difficult to distinguish pre-releases when using tags.
