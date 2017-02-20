From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: simp_le build fails because of acme dependency
Date: Mon, 20 Feb 2017 15:08:45 +0000
Message-ID: <23008.c281103015@nixpkgs.nixlore.dev>
In-Reply-To: <23008@nixpkgs.nixlore.dev>
References: <23008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23008#issuecomment-281103015
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally yes, but added running the tests and the plan is to get rid of simp_le for our acme module and use certbot so this shouldn't be used that much anyway much longer..
