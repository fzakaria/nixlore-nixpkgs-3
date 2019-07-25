From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string misuse
Date: Thu, 25 Jul 2019 21:43:05 +0000
Message-ID: <65367.c515225897@nixpkgs.nixlore.dev>
In-Reply-To: <65367@nixpkgs.nixlore.dev>
References: <65367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65367#issuecomment-515225897
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why were some of the enable options changed to a multi-line string with only one line of content, whereas others were changed to a simple string? (e.g. memcached vs yandex-disk or bind)
