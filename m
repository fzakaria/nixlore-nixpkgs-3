From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-{web,desktop}: 1.5.10 -> 1.5.12
Date: Sat, 07 Mar 2020 15:31:58 +0000
Message-ID: <81849.c596100074@nixpkgs.nixlore.dev>
In-Reply-To: <81849@nixpkgs.nixlore.dev>
References: <81849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81849#issuecomment-596100074
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pacien I found one problem though: it's not possible anymore to set `default_hs_url` and `default_server_config` at the same time (riot refuses to work in that case).
> I stumbled upon this issue as I have a `default_hs_url` in my config which worked perfectly fine with riot-web 1.5.10. A workaround is to set `default_server_config` to `null` (it's only used to set matrix.org as default hs atm). Do you think it's a good idea to unset `default_server_config` from `config.sample.json` by default?

There's no `default_hs_url` config key in the example config file: https://github.com/vector-im/riot-web/blob/develop/config.sample.json.
