From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd service: allow override of AuthorizedKeysFiles
Date: Wed, 30 Sep 2015 17:47:23 +0000
Message-ID: <10155.c144488643@nixpkgs.nixlore.dev>
In-Reply-To: <10155@nixpkgs.nixlore.dev>
References: <10155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10155#issuecomment-144488643
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I always tested with empty list and didn't realize that it was performing a merge, I see that now. It makes sense to keep the current behavior so I'll close the PR, but would be there a good way to completely override authorizedKeysFiles for my own machines?
