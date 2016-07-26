From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incompatible services.phpfpm change
Date: Tue, 26 Jul 2016 12:03:41 +0000
Message-ID: <17253.c235247744@nixpkgs.nixlore.dev>
In-Reply-To: <17253@nixpkgs.nixlore.dev>
References: <17253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17253#issuecomment-235247744
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand that proposal correctly, I don't think it's sufficient. I think a configuration.nix file should not break between release N and release N+1. IMHO, that message above should just be a warning and the old interface should be working until release N+2.

Will bringing back the old interface and adding a "trace" message, if being used, do the trick?
