From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wt3: 3.3.11 -> 3.4.0, wt4: 4.0.5 -> 4.1.0
Date: Mon, 05 Aug 2019 07:32:15 +0000
Message-ID: <65944.c518120637@nixpkgs.nixlore.dev>
In-Reply-To: <65944@nixpkgs.nixlore.dev>
References: <65944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65944#issuecomment-518120637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, I forgot that (in constrast to e.g. Hydra) all build outputs are written to a single log...

According to their installation page (https://www.webtoolkit.eu/wt/doc/reference/html/InstallationUnix.html) it doesn't seem as they miss the support of several platforms. Let's wait until `firebird` gets fixed on aarch64 :+1:
