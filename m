From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Streamline DPI settings
Date: Tue, 08 May 2018 13:47:55 +0000
Message-ID: <25892.c387408080@nixpkgs.nixlore.dev>
In-Reply-To: <25892@nixpkgs.nixlore.dev>
References: <25892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25892#issuecomment-387408080
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this -- it's now a simpler change to drop `fonts.fontconfig.dpi` option and document things a bit better. I can't test this on my desktop right now because channel is non-trivially broken for me; the changes seem reasonable so after testing we can supposedly merge.
