From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix cross compile (perl)
Date: Thu, 22 Nov 2018 20:46:38 +0000
Message-ID: <50926.c441117784@nixpkgs.nixlore.dev>
In-Reply-To: <50926@nixpkgs.nixlore.dev>
References: <50926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50926#issuecomment-441117784
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rebase this on the `staging` branch. That way the rebuilds introduced by this will have smaller priority and will not block other rebuilds.
