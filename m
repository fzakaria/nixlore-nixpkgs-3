From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: make shell string longer
Date: Tue, 20 Oct 2015 15:07:52 +0000
Message-ID: <10493.c149595697@nixpkgs.nixlore.dev>
In-Reply-To: <10493@nixpkgs.nixlore.dev>
References: <10493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10493#issuecomment-149595697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PATH_MAX` would take that much space, probably even in the resulting binary. I've only written several thousand lines in C++ several years ago (university stuff), so I'm not certain anymore.

Anyway, the patch was accepted upstream.
