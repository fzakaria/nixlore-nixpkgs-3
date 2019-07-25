From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Thu, 25 Jul 2019 14:16:42 +0000
Message-ID: <65213.c515061802@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-515061802
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The naive approach would be to simply look for any '.a' files in all outputs. It would contains lots of false positives, but it would be an improvement nonetheless.
