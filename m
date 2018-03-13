From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat no longer includes guile plugin on master
Date: Tue, 13 Mar 2018 06:27:13 +0000
Message-ID: <25270.c372560035@nixpkgs.nixlore.dev>
In-Reply-To: <25270@nixpkgs.nixlore.dev>
References: <25270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25270#issuecomment-372560035
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of the plugin split in #25274. However, since then I submitted #32174 which enables all plugins by default, so it should work. Is your nixpkgs up to date?
