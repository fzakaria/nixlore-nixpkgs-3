From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero-gui: only exclude darwin in meta.platforms
Date: Thu, 04 Jul 2019 16:39:03 +0000
Message-ID: <64305.c508535832@nixpkgs.nixlore.dev>
In-Reply-To: <64305@nixpkgs.nixlore.dev>
References: <64305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64305#issuecomment-508535832
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately qtwebengine is broken on darwin, so it's still accurate to exclude it :(
