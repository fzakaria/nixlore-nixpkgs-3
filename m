From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.4 -> 3.6.1
Date: Mon, 03 Apr 2017 13:36:48 +0000
Message-ID: <24589.c291144806@nixpkgs.nixlore.dev>
In-Reply-To: <24589@nixpkgs.nixlore.dev>
References: <24589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24589#issuecomment-291144806
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my bad! Thanks for clarification.
Anyway after investigation, when using `fetchFromGithub`, source root should apparently be `nomacs-${version}-src`. Depending of what is preferred between `fetchurl` and `fetchFromGithub`, I can adapt my commit so we can still update to 3.6.1.
