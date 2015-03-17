From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove unnecessary uses of static ids
Date: Tue, 17 Mar 2015 16:24:26 +0000
Message-ID: <6843.c82446075@nixpkgs.nixlore.dev>
In-Reply-To: <6843@nixpkgs.nixlore.dev>
References: <6843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6843#issuecomment-82446075
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a `uid` is dynamically assigned, does it stay the same `uid` permanently in that system, even if the user disables a service and then enables it again (possibly also enabling other services in-between)?
