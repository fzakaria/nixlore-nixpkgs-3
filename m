From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: init at 1.2.00.32451
Date: Thu, 12 Dec 2019 12:18:25 +0000
Message-ID: <75505.c564983640@nixpkgs.nixlore.dev>
In-Reply-To: <75505@nixpkgs.nixlore.dev>
References: <75505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75505#issuecomment-564983640
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to use `wrapGAppsHook` and `autoPatchelfHook`, and added some dependencies caught by the latter.
