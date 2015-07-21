From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cargo build yields a sha256 mismatch
Date: Tue, 21 Jul 2015 19:04:19 +0000
Message-ID: <8566.c123445195@nixpkgs.nixlore.dev>
In-Reply-To: <8566@nixpkgs.nixlore.dev>
References: <8566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8566#issuecomment-123445195
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #8862. I think the best fix for now is to remove `leaveDotGit`, since it's causing lots of hash mismatches and it doesn't seem to be needed for anything too important. I will fix it ASAP.
