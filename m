From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible: 2.8.4 -> 2.9.2
Date: Thu, 16 Jan 2020 16:17:20 +0000
Message-ID: <72844.c575227318@nixpkgs.nixlore.dev>
In-Reply-To: <72844@nixpkgs.nixlore.dev>
References: <72844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72844#issuecomment-575227318
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing I can think of is filepath unicode normalization, which certain filesystems on macOS do
