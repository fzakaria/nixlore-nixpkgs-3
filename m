From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing nixpkgs.ccl does not give me a ccl binary
Date: Wed, 28 Jun 2017 17:23:28 +0000
Message-ID: <26934.c311729416@nixpkgs.nixlore.dev>
In-Reply-To: <26934@nixpkgs.nixlore.dev>
References: <26934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26934#issuecomment-311729416
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I looked at their installation page and they seem to be basically recommending to run `lx86cl64` directly. I am OK with simply adding a symlink from `ccl` to whatever executable CCL installs on the current platform, editing the `ccl` script seems to be more hassle than use…
