From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cxxbridge` related build failure: `taskwarrior3` & `katvan`
Date: Thu, 31 Dec 2026 03:28:21 +0000
Message-ID: <608140.c8243021458@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8243021458
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another relevant conversation (that you've been a part of): https://github.com/corrosion-rs/corrosion/issues/588

Looks like you've been familiar with this issue for quite a while now. AI suggests that the alternative approach would be to build our own matching version of cxxbridge and let corrosion discover and use that, which would entail significantly more code for now and likely churn going forward.
