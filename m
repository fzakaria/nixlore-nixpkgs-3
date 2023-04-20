From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Thu, 20 Apr 2023 22:03:26 +0000
Message-ID: <41180.c1516997957@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1516997957
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about that, that change set seems more like something to leave for the systemd folks to figure out, if they wanna apply that logic to the rest of their codebase too. I think minimal changes to `src/shared/mkfs-util.c` should suffice for our purposes.
