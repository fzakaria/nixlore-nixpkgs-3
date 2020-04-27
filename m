From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 27 Apr 2020 12:16:35 +0000
Message-ID: <85862.c619948672@nixpkgs.nixlore.dev>
In-Reply-To: <85862@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#issuecomment-619948672
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR definitely needs a changelog entry, and we need to think about how migration paths should look like.

At least the `awstats` NixOS module, and the `service-runner` NixOS test seem to contain references to the `/var/spool/nginx`, which would need to be updated - possibly more.
