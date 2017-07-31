From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The piwik module has permission errors related to the unix socket it uses.
Date: Mon, 31 Jul 2017 07:20:32 +0000
Message-ID: <27704.c318988962@nixpkgs.nixlore.dev>
In-Reply-To: <27704@nixpkgs.nixlore.dev>
References: <27704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27704#issuecomment-318988962
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you post your piwik / nginx nixos config, please?

The socket should be owned by nginx, not by piwik. Could it be that you set `piwik.webServerUser` to `piwik`, instead of leaving the `nginx` default?
