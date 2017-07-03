From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for gnupg agent module
Date: Mon, 03 Jul 2017 12:10:14 +0000
Message-ID: <26888.c312629116@nixpkgs.nixlore.dev>
In-Reply-To: <26888@nixpkgs.nixlore.dev>
References: <26888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26888#issuecomment-312629116
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll mention that the `programs.gnupg.agent` material doesn't work for me without these packages---as @danielfullmer observes, I just get a hang on login.  With the changes, it works great!
