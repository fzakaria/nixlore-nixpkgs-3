From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debianutils: 4.8.6.3 -> 4.9
Date: Fri, 01 Nov 2019 09:18:27 +0000
Message-ID: <69514.c548720155@nixpkgs.nixlore.dev>
In-Reply-To: <69514@nixpkgs.nixlore.dev>
References: <69514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69514#issuecomment-548720155
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

debianutils 4.9 uses``` O_TMPFILE``` which is Linux-only.

I tried to report a bug to Debian, but oh boy, it is not easy, their command line tool is not packaged and it took me some time to craft that specific mail but it got rejected.

Marking as broken on darwin.
