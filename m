From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use --disable-setuid-sandbox by default
Date: Wed, 03 Aug 2016 17:34:48 +0000
Message-ID: <17485.c237309143@nixpkgs.nixlore.dev>
In-Reply-To: <17485@nixpkgs.nixlore.dev>
References: <17485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17485#issuecomment-237309143
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it, the SUID sandbox isn't available for Nixpkgs users anyway, so all this flag accomplishes is to allow chromium to run on grsecurity.
