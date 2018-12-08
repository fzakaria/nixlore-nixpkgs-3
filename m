From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libosmocore: 0.9.6 -> 0.12.1
Date: Sat, 08 Dec 2018 17:06:20 +0000
Message-ID: <51742.c445474061@nixpkgs.nixlore.dev>
In-Reply-To: <51742@nixpkgs.nixlore.dev>
References: <51742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51742#issuecomment-445474061
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be problem with time.h on darwin: `error: unknown type name 'clockid_t'; did you mean 'clock_t'?`
