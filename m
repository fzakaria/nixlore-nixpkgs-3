From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: turn filetype and syntax before sourcing the plugins
Date: Tue, 07 Jan 2020 01:10:12 +0000
Message-ID: <77143.c571386929@nixpkgs.nixlore.dev>
In-Reply-To: <77143@nixpkgs.nixlore.dev>
References: <77143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77143#issuecomment-571386929
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, indeed.

In #66536, we fixed the manifest generation but the runtime was still broken. This PR reverts #66536 and just fixes the root cause of us not respecting the recommend usage of the plugins we support, Pathogen, Vam and Plug.
