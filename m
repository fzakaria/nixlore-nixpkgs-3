From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 17:08:50 +0000
Message-ID: <14695.c210053291@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-210053291
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I've recently replaced `buildEnv` with `makeLibraryPath` for `atom` to fix it. Would it cause problems?
