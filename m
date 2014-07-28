From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgrade docker to 1.1.2 and add docker module
Date: Mon, 28 Jul 2014 04:17:27 +0000
Message-ID: <3391.c50298957@nixpkgs.nixlore.dev>
In-Reply-To: <3391@nixpkgs.nixlore.dev>
References: <3391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3391#issuecomment-50298957
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `types.lines` instead of `types.str` fot `extraOptions`. Besides that, looks good to me.
