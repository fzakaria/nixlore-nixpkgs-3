From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-gui: revert part of 2e359d9
Date: Fri, 31 May 2019 07:06:22 +0000
Message-ID: <62261.c497600808@nixpkgs.nixlore.dev>
In-Reply-To: <62261@nixpkgs.nixlore.dev>
References: <62261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62261#issuecomment-497600808
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @bricewge.

Looks good to me. I guess the paths are needed since dynamically loaded runtime dependencies cannot be determined automatically. @Ma27 what do you think?
