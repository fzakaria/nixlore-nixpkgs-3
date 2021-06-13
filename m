From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inotify.max_user_instances default very low for using containers
Date: Sun, 13 Jun 2021 18:10:08 +0000
Message-ID: <36214.c860249879@nixpkgs.nixlore.dev>
In-Reply-To: <36214@nixpkgs.nixlore.dev>
References: <36214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36214#issuecomment-860249879
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `5.13`, this might be a non issue if we did the right thing.

- https://github.com/torvalds/linux/commit/ac7b79fd190b02e7151bc7d2b9da692f537657f3
- https://github.com/torvalds/linux/commit/92890123749bafc317bbfacbe0a62ce08d78efb7
