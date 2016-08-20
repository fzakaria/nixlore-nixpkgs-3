From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt 5 setup hook sets -fPIC which can break builds
Date: Sat, 20 Aug 2016 19:31:17 +0000
Message-ID: <17862.c241219167@nixpkgs.nixlore.dev>
In-Reply-To: <17862@nixpkgs.nixlore.dev>
References: <17862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17862#issuecomment-241219167
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I'm not sure how effective those optimizations are and what is to measure... Generally I'm against optimizations that require downstream modifications like that, but I don't have a strong opinion here.
