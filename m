From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium-vaapi: init
Date: Mon, 13 Apr 2020 12:29:01 +0000
Message-ID: <85076.r392115228@nixpkgs.nixlore.dev>
In-Reply-To: <85076@nixpkgs.nixlore.dev>
References: <85076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85076#pullrequestreview-392115228
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd also prefer to enable VA-API by default (vs. adding `chroium-vaapi`). I've added my current thoughts in #82443. If we try to resolve all major issues first we should hopefully be able to succeed this time.
