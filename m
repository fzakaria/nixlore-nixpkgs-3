From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clamav: Fixed typo preventing clamd service from starting
Date: Thu, 10 Nov 2016 05:38:04 +0000
Message-ID: <20304.c259605825@nixpkgs.nixlore.dev>
In-Reply-To: <20304@nixpkgs.nixlore.dev>
References: <20304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20304#issuecomment-259605825
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sbin should be a symlink to bin. What error are you observing?
