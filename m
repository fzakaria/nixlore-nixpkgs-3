From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Fri, 18 Nov 2016 14:33:07 +0000
Message-ID: <20490.c261545423@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261545423
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.8.7 was initially botched by upstream, it didn't build at all. I don't think the fixed 4.8.7 ever had a chance to build on Hydra, due to 4.8.8 coming out almost immediately.
