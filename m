From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 17:07:37 +0000
Message-ID: <14695.c210052784@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-210052784
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny That approach of setting `LD_LIBRARY_PATH` was chosen because I based the initial version of the google-chrome package on Atom, which had [similar requirements](https://github.com/NixOS/nixpkgs/blob/67d2972645ca73062fd3bc8d99865013b31eb739/pkgs/applications/editors/atom/default.nix).
