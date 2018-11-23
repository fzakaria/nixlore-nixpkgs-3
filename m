From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant: copy sample config into output
Date: Fri, 23 Nov 2018 11:15:39 +0000
Message-ID: <50038.c441214974@nixpkgs.nixlore.dev>
In-Reply-To: <50038@nixpkgs.nixlore.dev>
References: <50038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50038#issuecomment-441214974
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>not really sure if we really want the entire configuration as default

Yes, this wouldn't actually make it default. But that is indeed a bit incongruous with the path, so I'll move it to share/doc.
