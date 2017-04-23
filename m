From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Sun, 23 Apr 2017 12:55:39 +0000
Message-ID: <24786.c296441494@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-296441494
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a new version; we now have a separate type `stringPath` which accepts only strings -- this way the code and my intent is much more clear.
