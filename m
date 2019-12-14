From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_13, grafana-6.5.1: backport to 19.09
Date: Sat, 14 Dec 2019 14:44:29 +0000
Message-ID: <74498.c565723927@nixpkgs.nixlore.dev>
In-Reply-To: <74498@nixpkgs.nixlore.dev>
References: <74498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74498#issuecomment-565723927
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir While I do think that the grafana team would publish important security patch releases for 6.4 if they were necessary, I also think that the bug fixes in the last three releases ([6.5.0 to 6.5.2](https://github.com/grafana/grafana/releases)), which are not available on 6.4, are worth having the [slight backwards incompatibilities](https://grafana.com/docs/grafana/latest/installation/upgrading/#upgrading-to-v6-5) between minor releases, even on stable.

However I wouldn't suggest to backport major version bumps to stable.
