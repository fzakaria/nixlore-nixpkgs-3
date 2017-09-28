From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging firefox extensions
Date: Thu, 28 Sep 2017 12:47:54 +0000
Message-ID: <15959.c332825534@nixpkgs.nixlore.dev>
In-Reply-To: <15959@nixpkgs.nixlore.dev>
References: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959#issuecomment-332825534
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note also that the old binary bundle runs entirely from the Nix store (as far as the "bundled" payload is concerned), it only copies the initial bookmarks file into the runtime profile directory on first run, My main motivation for the for-source version is not firefox-with-extensions but tor-browser-bundle-from-source.
