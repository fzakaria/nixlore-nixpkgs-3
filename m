From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual : clearer meta.platforms description
Date: Sat, 04 Nov 2017 14:57:25 +0000
Message-ID: <31246.c341903102@nixpkgs.nixlore.dev>
In-Reply-To: <31246@nixpkgs.nixlore.dev>
References: <31246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31246#issuecomment-341903102
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd remove them, it'll become wrong and cause more PRs fixing the lines later on. Meanwhile, people familiar with platform names will (probably) have no trouble finding familiarity at the bottom of the file.
