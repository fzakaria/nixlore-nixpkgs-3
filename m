From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updated rustBeta & rustNightly; renamed rustUnstable to rustNightly
Date: Tue, 29 Nov 2016 16:17:27 +0000
Message-ID: <20780.r10569133@nixpkgs.nixlore.dev>
In-Reply-To: <20780@nixpkgs.nixlore.dev>
References: <20780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20780#pullrequestreview-10569133
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checked all the points we were talking about:
- added i686 support on rustNightlyBin
- reverted 'rm -f' to rm || true'
- removed hardcoded 'channel'
