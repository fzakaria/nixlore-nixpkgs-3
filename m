From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Sat, 02 Nov 2019 02:12:15 +0000
Message-ID: <72353.r310751084@nixpkgs.nixlore.dev>
In-Reply-To: <72353@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#pullrequestreview-310751084
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please remove all instances of pulling down wheels when a source distribution is available, the only way a wheel should be allowed is if there no way to pull down source through pypi or the repo
