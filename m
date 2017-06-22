From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-mac fails to build (doesn't finish 'Fill Info.plist')
Date: Thu, 22 Jun 2017 23:26:29 +0000
Message-ID: <26774.c310529665@nixpkgs.nixlore.dev>
In-Reply-To: <26774@nixpkgs.nixlore.dev>
References: <26774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26774#issuecomment-310529665
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think this could be a race condition issue in xcbuild. Can you retry building a few times just so we can confirm it isn't?
