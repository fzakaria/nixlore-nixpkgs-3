From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-transcoding: init at 0.25.2
Date: Sat, 06 Jun 2020 16:52:50 +0000
Message-ID: <69102.c640088784@nixpkgs.nixlore.dev>
In-Reply-To: <69102@nixpkgs.nixlore.dev>
References: <69102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69102#issuecomment-640088784
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think I’ve got this figured out! I needed to tweak the derivations for both mkvtoolnix (#89584) and handbrake (#89674) but now video-transcoding itself builds and runs. Once those PRs have been merged I’ll update this one.
