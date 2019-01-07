From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: add bridge without address specified
Date: Mon, 07 Jan 2019 13:23:13 +0000
Message-ID: <53419.c451933123@nixpkgs.nixlore.dev>
In-Reply-To: <53419@nixpkgs.nixlore.dev>
References: <53419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53419#issuecomment-451933123
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now added a test that checks that bridge is actually created without local/host IP addresses specified.
