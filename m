From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/wezterm: init
Date: Thu, 17 Dec 2026 22:35:38 +0000
Message-ID: <599780.r6401465499@nixpkgs.nixlore.dev>
In-Reply-To: <599780@nixpkgs.nixlore.dev>
References: <599780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599780#pullrequestreview-6401465499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223538.7ROYxplUe2TLfqVyk1yzetYwslygf8SvLoY4T7Mh2yY@z>

I think the most important feature the module should have is, that the remote mux server should be started on a headless system. Otherwise, I do not see why we should have such a thin wrapper module.
