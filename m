From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: fix interpolation error and move services to own target
Date: Sat, 15 Apr 2017 08:44:47 +0000
Message-ID: <24921.c294280598@nixpkgs.nixlore.dev>
In-Reply-To: <24921@nixpkgs.nixlore.dev>
References: <24921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24921#issuecomment-294280598
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you need toString? imap nethod should always return numbers.
