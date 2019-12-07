From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reviewdog: 0.9.12 -> 0.9.14
Date: Sat, 07 Dec 2019 23:47:03 +0000
Message-ID: <74798.c562896904@nixpkgs.nixlore.dev>
In-Reply-To: <74798@nixpkgs.nixlore.dev>
References: <74798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74798#issuecomment-562896904
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing, it was failing because an issue with `buildGoModule` https://github.com/NixOS/nixpkgs/pull/74811
