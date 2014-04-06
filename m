From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create 'postgres' user and use pg_isready
Date: Sun, 06 Apr 2014 14:58:49 +0000
Message-ID: <2147.c39670480@nixpkgs.nixlore.dev>
In-Reply-To: <2147@nixpkgs.nixlore.dev>
References: <2147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2147#issuecomment-39670480
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Do you think it's OK to unconditionally use a binary from pg 9.3 even if the server is running an earlier version?
