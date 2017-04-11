From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Tue, 11 Apr 2017 13:15:01 +0000
Message-ID: <24786.c293257356@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-293257356
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp That's okay, what I mean is that either the type should be `shellPackage` and `shellPath` should be required everywhere, or (if the type is left as is) arbitrary paths should be allowed, as in the type. And under no circumstances should `check` throw!
