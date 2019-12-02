From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable consult the checksum database on build
Date: Mon, 02 Dec 2019 01:58:20 +0000
Message-ID: <74811.c560194060@nixpkgs.nixlore.dev>
In-Reply-To: <74811@nixpkgs.nixlore.dev>
References: <74811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74811#issuecomment-560194060
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails anyway since it tries to hit the network right? This issue blocked me here until I changed the version of Go used, based on another package using a similar workaround: https://github.com/NixOS/nixpkgs/pull/73613
