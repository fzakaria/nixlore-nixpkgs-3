From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3blocks: specify supported platforms
Date: Fri, 13 Jan 2017 17:56:28 +0000
Message-ID: <21858.c272503273@nixpkgs.nixlore.dev>
In-Reply-To: <21858@nixpkgs.nixlore.dev>
References: <21858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21858#issuecomment-272503273
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke master. I think it needs a `with platforms;`? Also, might there be a plain bsd platform list for `bsd ++ linux`?
