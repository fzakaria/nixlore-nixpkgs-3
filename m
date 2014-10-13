From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added the dlib machine learning library.
Date: Mon, 13 Oct 2014 11:01:13 +0000
Message-ID: <4408.c58876223@nixpkgs.nixlore.dev>
In-Reply-To: <4408@nixpkgs.nixlore.dev>
References: <4408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4408#issuecomment-58876223
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we don't restrict the meta.platforms and do restrict meta.hydraPlatforms then the first person to notice if something is broken on darwin is the person who tries to install it. That's also a pretty bad experience IMO. I'd prefer to let hydra test it and then restrict the platform based on that, but it would be nice to decide on a general policy for this to avoid confusion.
