From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications fail due to xcb plugin mismatch
Date: Tue, 04 Apr 2017 16:55:27 +0000
Message-ID: <24256.c291563605@nixpkgs.nixlore.dev>
In-Reply-To: <24256@nixpkgs.nixlore.dev>
References: <24256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24256#issuecomment-291563605
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related discussion: https://github.com/NixOS/nixpkgs/pull/24133

For now one should remove everything that installs Qt plugins (not input ones, they are good) from their environment to fix this -- usually that's `qtbase`, `qtEnv` or other Qt packages.

cc @ttuegel
