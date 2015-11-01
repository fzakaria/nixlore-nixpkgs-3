From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Travis build fails more often than it doesn't
Date: Sun, 01 Nov 2015 09:52:04 +0000
Message-ID: <6652.c152813692@nixpkgs.nixlore.dev>
In-Reply-To: <6652@nixpkgs.nixlore.dev>
References: <6652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6652#issuecomment-152813692
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, a test hook that generates about 10% false-positives is useless. I'd be perfectly happy if we'd just disable the travis-ci builds for Nipkgs.
