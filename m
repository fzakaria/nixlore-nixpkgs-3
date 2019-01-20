From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin Go failure on staging-next
Date: Sun, 20 Jan 2019 11:40:09 +0000
Message-ID: <54363.c455858949@nixpkgs.nixlore.dev>
In-Reply-To: <54363@nixpkgs.nixlore.dev>
References: <54363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54363#issuecomment-455858949
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a suspicion that's an intermittent issue: `pipe: too many open files`.
