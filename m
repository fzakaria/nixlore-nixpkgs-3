From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs packages update: 2019-06-06
Date: Tue, 11 Jun 2019 20:06:40 +0000
Message-ID: <62784.c501002473@nixpkgs.nixlore.dev>
In-Reply-To: <62784@nixpkgs.nixlore.dev>
References: <62784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62784#issuecomment-501002473
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During this update, there was an update script invocation error which resulted in melpa-stable-packages to also include all the unstable packages.

I have re-run the script correctly, and #62995 removes all the unstable packages that were accidentally included.
