From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: remove "getty@tty1.service" conflict definition
Date: Mon, 30 Oct 2017 07:48:11 +0000
Message-ID: <30893.c340366921@nixpkgs.nixlore.dev>
In-Reply-To: <30893@nixpkgs.nixlore.dev>
References: <30893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30893#issuecomment-340366921
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks booting into GDM again.
Update: only on NVIDIA binary driver, Intel looks OK
