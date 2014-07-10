From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Be more obvious about using bash features
Date: Thu, 10 Jul 2014 13:23:55 +0000
Message-ID: <3207.c48603247@nixpkgs.nixlore.dev>
In-Reply-To: <3207@nixpkgs.nixlore.dev>
References: <3207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3207#issuecomment-48603247
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. We shouldn't use `@shell@` for this but rather `${stdenv.shell}`, which is guaranteed to be bash.
