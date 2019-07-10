From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Wed, 10 Jul 2019 18:59:30 +0000
Message-ID: <64523.c510186892@nixpkgs.nixlore.dev>
In-Reply-To: <64523@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#issuecomment-510186892
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't try and build from wheel packages - I don't think it's possible. If there's a version you can't find a tarball for, try and get it using `fetchFromGitHub` instead.
