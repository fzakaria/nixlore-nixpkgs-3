From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 17:24:56 +0000
Message-ID: <85700.c617918683@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617918683
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Sounds good to me, in general I think it's better to explicitly encode runtime dependencies, but for this specific case I've been convinced that it's OK to rely on the system installed dependency.
