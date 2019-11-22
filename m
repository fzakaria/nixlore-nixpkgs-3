From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable failing test on darwin
Date: Fri, 22 Nov 2019 20:02:48 +0000
Message-ID: <73826.c557674276@nixpkgs.nixlore.dev>
In-Reply-To: <73826@nixpkgs.nixlore.dev>
References: <73826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73826#issuecomment-557674276
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your concern, but these are new tests so either the test behaves a bit different or the null behaviour was only fixed on linux (no regression). Let's just re-evaluate with the next update similar to `t1700-split-index`.
