From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add fqdn to /etc/hosts
Date: Tue, 29 Oct 2019 09:50:58 +0000
Message-ID: <72077.c547340314@nixpkgs.nixlore.dev>
In-Reply-To: <72077@nixpkgs.nixlore.dev>
References: <72077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72077#issuecomment-547340314
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about cases where /etc/hostname itself is a fqdn?

Referring to the man-page hostname(5), it should only includes the hostname.
But we could add fqdn detection, so it does not add fqdn with duplicated domain suffix. (e.g.: foo.bar.com.bar.com)

How does this sound for you?
