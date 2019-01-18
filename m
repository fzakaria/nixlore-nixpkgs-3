From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber on Darwin
Date: Fri, 18 Jan 2019 20:28:14 +0000
Message-ID: <35477.c455677546@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477#issuecomment-455677546
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this a little on Darwin. Out of the current perlPackages in all-packages:
Working pkgs on current master:
- [x] exiftool
- [ ] ack
- [ ] perlcritic
- [ ] youtube-viewer

Working using this PR:
- [x] exiftool
- [x] ack
- [x] perlcritic
- [x] youtube-viewer

Just wanted to bump this because of #47302
