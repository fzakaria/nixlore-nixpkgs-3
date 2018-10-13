From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Update openssh to 7.8p1, disable DSA host keys in client-side config
Date: Sat, 13 Oct 2018 13:53:30 +0000
Message-ID: <47312.c429543770@nixpkgs.nixlore.dev>
In-Reply-To: <47312@nixpkgs.nixlore.dev>
References: <47312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47312#issuecomment-429543770
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easiest way to get DSA removal in is to have it depend on `system.stateVersion >= "19.03"`.
