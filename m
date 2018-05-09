From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tempita: 0.5.2 -> 0.5.3-2016-09-28, Python 3 support
Date: Wed, 09 May 2018 09:01:31 +0000
Message-ID: <39692.c387672871@nixpkgs.nixlore.dev>
In-Reply-To: <39692@nixpkgs.nixlore.dev>
References: <39692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39692#issuecomment-387672871
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We typically indeed only stick to releases, and preferably those that are on PyPI. Sometimes, it simply happens that packages are abandoned, and sometimes forks are created and maintained.

Preferably, the fork would:
1. cut releases
2. request usage of the tempita name on PyPI

Could you ask if they could? Otherwise, we could use this one anyway. In that case, point to the date of the revision, and use that as version.
