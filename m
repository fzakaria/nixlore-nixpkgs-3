From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: init at 3.4.0
Date: Sat, 10 Jun 2017 22:11:19 +0000
Message-ID: <26408.c307593166@nixpkgs.nixlore.dev>
In-Reply-To: <26408@nixpkgs.nixlore.dev>
References: <26408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26408#issuecomment-307593166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qt applications will also use gtk3 file dialogs if the environment is set up this way. This leads to crashes of the application if `wrapGAppsHook` is not set.
