From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: make shell string longer
Date: Tue, 20 Oct 2015 07:22:15 +0000
Message-ID: <10493.c149460729@nixpkgs.nixlore.dev>
In-Reply-To: <10493@nixpkgs.nixlore.dev>
References: <10493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10493#issuecomment-149460729
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not make it exactly as long as it needs to be? `char modern_shell[] = SHELL;`

Note: I'm not certain which C/++ standards this requires, but it shouldn't succeed while doing something unexpected, like the fixed-length string can.
