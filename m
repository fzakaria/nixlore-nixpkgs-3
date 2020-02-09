From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update EDA tools
Date: Sun, 09 Feb 2020 22:05:28 +0000
Message-ID: <79572.c583899321@nixpkgs.nixlore.dev>
In-Reply-To: <79572@nixpkgs.nixlore.dev>
References: <79572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79572#issuecomment-583899321
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*sigh* I was hoping this issue would not come up here too...

For context, @sbourdeauducq is the developer of nMigen's predecessor Migen, and CEO of M-Labs, whitequark's former employer. The `nmigen/nmigen` repository is the repository where active development happens and is controlled by nMigen's lead and almost sole developer (@whitequark, see https://github.com/nmigen/nmigen/graphs/contributors). whitequark is also the sole controller of the PyPI packages, which the nixpkgs packages should move over to once there is an official stable release there. Currently, the only change in the m-labs repositories, other than being several days out of date, is to [remove the credit for whitequark's current employer and the current funder of nMigen development](https://github.com/m-labs/nmigen/commit/7245b1e4c2c852e8a7b03028fe4614553ceddac5). You can also see a [long and unpleasant Twitter thread about this issue](https://twitter.com/M_Labs_Ltd/status/1225400771732267009).

Obviously, the decision is up to those with nixpkgs commit access, but I do not believe this request is being made in good faith, and as the sole maintainer of these packages I am definitely uninterested in pointing them to a disgruntled former employer's clearly-downstream repository. Indeed, it would have been impossible to; at the time of this pull request, the current versions in m-labs' repository did not build together.

Sébastien – my sincerest hope is that you can reflect on [what people are telling you](https://twitter.com/ktemkin/status/1226453047145971713) about this situation and act in a less toxically passive-aggressive manner towards your (ex-)employees; it would be better for yourself, for M-Labs, and for the EDA community as a whole. I realize that GitHub is not the appropriate place for life advice, but nor is it the appropriate place for you to continue your vendetta against your ex-employee.

To the nixpkgs maintainers – sorry that this interpersonal dispute has reached your shores.
