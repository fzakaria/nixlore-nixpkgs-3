From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: support "full.pem" (for lighttpd)
Date: Thu, 08 Jun 2017 19:31:00 +0000
Message-ID: <26459.c307204208@nixpkgs.nixlore.dev>
In-Reply-To: <26459@nixpkgs.nixlore.dev>
References: <26459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26459#issuecomment-307204208
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  What happens if security.acme.preliminarySelfsigned = false? I'll test later today.

I grepped the journal for "lighttpd\|systemd" after rebuilding my system with this config. There were no warnings/errors related to missing acme-selfsigned-certificates.target. So I guess we can leave that as is.
