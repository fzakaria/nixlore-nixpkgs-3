From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup PostgreSQL for state version 17.09
Date: Sun, 14 May 2017 22:16:08 +0000
Message-ID: <25753.r38009732@nixpkgs.nixlore.dev>
In-Reply-To: <25753@nixpkgs.nixlore.dev>
References: <25753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25753#pullrequestreview-38009732
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty good!

I think that all that's missing is a release note that explains the change and how to upgrade from 9.5 to 9.6 including changing the `createuser -s postgres`
