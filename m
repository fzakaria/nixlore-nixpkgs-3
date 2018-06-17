From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update rspamd
Date: Sun, 17 Jun 2018 10:38:53 +0000
Message-ID: <40434.c397869868@nixpkgs.nixlore.dev>
In-Reply-To: <40434@nixpkgs.nixlore.dev>
References: <40434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40434#issuecomment-397869868
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please review #40418.

Let's also discuss the changes to the rspamd service. In my branch, when I made a support for milter-less setup, I _removed_ some options from the service to allow for more flexibility in `extraConfig`. This branch _adds_ options.

Thoughts?
