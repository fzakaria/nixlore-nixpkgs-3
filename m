From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm_11: 11.27.0 -> 11.29.1
Date: Sat, 19 Dec 2026 14:27:06 +0000
Message-ID: <604673.c7868779494@nixpkgs.nixlore.dev>
In-Reply-To: <604673@nixpkgs.nixlore.dev>
References: <604673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604673#issuecomment-7868779494
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219142706.9s7UGzE5in4mZQ1KizvLFXlk2hgTwk8Lu9n-Ub8XZkc@z>

I have added gifenc used by `vencord` into our integration test. Seems like it is causing a hash miss now, as observed in https://github.com/NixOS/nixpkgs/pull/569968#issuecomment-7051192960 I think.

I'll check if we can remediate this
