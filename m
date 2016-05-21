From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleai: init at 0.7.11
Date: Sat, 21 May 2016 06:40:27 +0000
Message-ID: <14912.c220762161@nixpkgs.nixlore.dev>
In-Reply-To: <14912@nixpkgs.nixlore.dev>
References: <14912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14912#issuecomment-220762161
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging from the log
- you need to add `numpy` as `propagatedBuildInput`
- this package does not work with Python 3, and therefore it needs `disabled = isPy3k`.
