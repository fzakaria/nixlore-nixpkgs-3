From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: allow gtk-free builds
Date: Thu, 05 Jan 2017 00:17:17 +0000
Message-ID: <21658.c270525873@nixpkgs.nixlore.dev>
In-Reply-To: <21658@nixpkgs.nixlore.dev>
References: <21658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658#issuecomment-270525873
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the change requested by @the-kenny. This means there are `cp` failures included in the build output now, but the result is the same.
