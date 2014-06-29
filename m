From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Use systemd timer instead of cron
Date: Sun, 29 Jun 2014 18:47:31 +0000
Message-ID: <2758.c47467150@nixpkgs.nixlore.dev>
In-Reply-To: <2758@nixpkgs.nixlore.dev>
References: <2758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2758#issuecomment-47467150
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on ‘every set period’, using cron is far more versatile. Maybe we want to run every Wednesday, Thursday and Friday evening only or something. This is important in presence of network shares, varying sleep patterns and whatever else.
