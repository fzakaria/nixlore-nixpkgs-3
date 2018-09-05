From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qesteidutil: Fixes build from Qt upgrade.
Date: Wed, 05 Sep 2018 07:05:21 +0000
Message-ID: <46083.c418622245@nixpkgs.nixlore.dev>
In-Reply-To: <46083@nixpkgs.nixlore.dev>
References: <46083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46083#issuecomment-418622245
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... cutting the fix and keeping the header changes in a custom patch can be done.

Since this is a security-sensitive application, we should only apply appstream patches, not try to make our own, so I think it's fine.
