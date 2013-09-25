From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: add linux 3.12-rc2
Date: Wed, 25 Sep 2013 11:28:03 +0000
Message-ID: <1010.c25078760@nixpkgs.nixlore.dev>
In-Reply-To: <1010@nixpkgs.nixlore.dev>
References: <1010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1010#issuecomment-25078760
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know that it's disabled, even if it is built as a module, which is a bit unfortunate :-/
Haven't had the time yet to properly do the fallback implementation on the SUID sandbox, which IMHO is a better solution (even though I don't particularily like having another SUID binary laying around), because until 3.12 or later becomes the default kernel on NixOS will take even longer.
