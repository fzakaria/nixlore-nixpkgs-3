From: "shen390s" <shen390s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: re-run of nixos-rebuild may be failed if the first run of nixos-rebuild failed
Date: Tue, 12 May 2015 02:30:41 +0000
Message-ID: <7806.c101105536@nixpkgs.nixlore.dev>
In-Reply-To: <7806@nixpkgs.nixlore.dev>
References: <7806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7806#issuecomment-101105536
X-GitHub-Login: shen390s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe it's better to add safe guard for this case, the problem will occur easily  when network connection is not very stable
