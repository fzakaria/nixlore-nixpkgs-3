From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skopeo: 0.1.18 -> 0.1.22
Date: Thu, 29 Jun 2017 06:44:58 +0000
Message-ID: <26935.c311877225@nixpkgs.nixlore.dev>
In-Reply-To: <26935@nixpkgs.nixlore.dev>
References: <26935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26935#issuecomment-311877225
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus i decided not to be that destructive and instead silently ignore the error caused by missing permissions.
The original code does ignore the cert dir if it is missing so i added the same logic for the permission error.

In case someone cares about maintaining its certs.d folder everything works out as expected.
