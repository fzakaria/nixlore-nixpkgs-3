From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geckodriver is broken on master
Date: Fri, 23 Feb 2018 03:19:41 +0000
Message-ID: <35301.c367898167@nixpkgs.nixlore.dev>
In-Reply-To: <35301@nixpkgs.nixlore.dev>
References: <35301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35301#issuecomment-367898167
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the easy road will be to revert to the binary version until Mozilla update its package. See <https://github.com/mozilla/geckodriver/releases>. Alternatives would be to patch 0.19.1 version or use a non official version from mozilla central which no longer uses the problematic `slog` crate..
