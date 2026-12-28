From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymapp: 1.3.7 -> 2.2.3
Date: Mon, 28 Dec 2026 10:09:56 +0000
Message-ID: <606232.c8146804814@nixpkgs.nixlore.dev>
In-Reply-To: <606232@nixpkgs.nixlore.dev>
References: <606232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606232#issuecomment-8146804814
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I noticed now that the supported systems seems to list aarch64-linux, but zsa does not ship builds for that. So we should exclude those
