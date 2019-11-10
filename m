From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] elasticsearchPlugins: add ingest-attachment
Date: Sun, 10 Nov 2019 06:02:53 +0000
Message-ID: <73150.c552166499@nixpkgs.nixlore.dev>
In-Reply-To: <73150@nixpkgs.nixlore.dev>
References: <73150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73150#issuecomment-552166499
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so, i realized that this fails with `error: unsupported version 6.8.3 for plugin ingest-attachment` since i rebased it onto master from 19.03... but all of the plugins have the same version for 6.8.3, so they're all broken since https://github.com/NixOS/nixpkgs/commit/3ab433df342c4196a8210fa631ceece9096a445b. shall i fix them in this pull request?

edit: they're also broken for elasticsearch 7 due to the same version mismatch issue. does nobody use elasticsearch plugins?
