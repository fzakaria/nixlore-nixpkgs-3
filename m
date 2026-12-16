From: "faretek1" <faretek1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde-thumbnailer-apk: init at 2.0
Date: Wed, 16 Dec 2026 20:14:31 +0000
Message-ID: <597654.c7784316206@nixpkgs.nixlore.dev>
In-Reply-To: <597654@nixpkgs.nixlore.dev>
References: <597654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597654#issuecomment-7784316206
X-GitHub-Login: faretek1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216201431.BdlN7qAKwj1ME-XcIGlS1q0VR6A3ziFZEciQLBb_yqY@z>

I can confirm that it works. I just add it to `environment.systemPackages` similarly to e.g. `kdePackages.ffmpegthumbnailer` and it works (see the fdroid and nix-on-droid apk files):

https://github.com/user-attachments/assets/a55cdaed-865a-41e5-8f7d-0eb622bc371e
