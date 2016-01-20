From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make /var/lib/postfix world-readable
Date: Wed, 20 Jan 2016 13:08:15 +0000
Message-ID: <12459.c173198268@nixpkgs.nixlore.dev>
In-Reply-To: <12459@nixpkgs.nixlore.dev>
References: <12459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12459#issuecomment-173198268
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing that comes to mind -- I don't see any way by which Postfix would know to use our `postdrop` group. What permissions and owning group do `/var/lib/postfix/queue/{public,maildrop}` have in the end?
