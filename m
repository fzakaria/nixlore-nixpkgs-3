From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Sun, 03 May 2020 19:35:18 +0000
Message-ID: <85561.c623168264@nixpkgs.nixlore.dev>
In-Reply-To: <85561@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#issuecomment-623168264
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting that 2019.2.0 works on 20.03, thanks @mweinelt, I thought it might suffer from the same bug as on unstable.

salt 2019.2.4 requires an old PyYaml as [specified here](https://github.com/saltstack/salt/blob/v2019.2.4/requirements/base.txt).
I made prs with overrides for 19.09 and 20.03 in #86651 and #86653.
