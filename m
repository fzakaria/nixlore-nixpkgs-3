From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.dm-sonnet: 1.30 -> 1.33
Date: Wed, 26 Jun 2019 19:41:50 +0000
Message-ID: <63809.c506017323@nixpkgs.nixlore.dev>
In-Reply-To: <63809@nixpkgs.nixlore.dev>
References: <63809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63809#issuecomment-506017323
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is good to go from my side. @kalbasit do you want to take a look at the changes to `build-bazel-package`? They are a no-op for existing packages and fix the build for packages without any external dependencies (like `tensorflow-probability`).
