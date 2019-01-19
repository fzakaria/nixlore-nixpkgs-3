From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Sat, 19 Jan 2019 02:13:19 +0000
Message-ID: <54083.c455740518@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455740518
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, `gst-inspect-1.0` has similar issue and we also solved it by `$NIX_PROFILE`-aware wrapper: https://github.com/NixOS/nixpkgs/issues/10559#issuecomment-455716861
