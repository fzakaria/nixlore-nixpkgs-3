From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix60.*: Add `lib.warn`
Date: Fri, 11 Dec 2026 16:14:12 +0000
Message-ID: <591252.c7626821915@nixpkgs.nixlore.dev>
In-Reply-To: <591252@nixpkgs.nixlore.dev>
References: <591252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591252#issuecomment-7626821915
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211161412.XIPfWihpyFPytSev2WJZ5EgflJWQlTOCfPv3xK7_wWk@z>

It makes sense that evaluation fails, since it gets a `lib.warn` which counts as an "eval error". The eval errors can therefore be ignored
