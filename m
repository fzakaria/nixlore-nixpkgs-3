From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: fix libwebp missing library path on OSX
Date: Mon, 25 Jul 2016 10:35:31 +0000
Message-ID: <17198.c234919148@nixpkgs.nixlore.dev>
In-Reply-To: <17198@nixpkgs.nixlore.dev>
References: <17198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17198#issuecomment-234919148
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed missing libobjc dependency. But the CI check is failing due to timeout...
