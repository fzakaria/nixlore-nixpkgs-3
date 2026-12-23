From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tinyconfig: fix kernel builder no modules build path
Date: Wed, 23 Dec 2026 13:20:00 +0000
Message-ID: <606403.r6480017797@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403#pullrequestreview-6480017797
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223132000.OGtnnMKIo77LMMis9k8ZPaF8n4U-UlZoVCWAwQcw8tA@z>

Changes requested.

Are you sure this is the correct fix? The `config` thing from above is already adding `CONFIG_` to each thing.
