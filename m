From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: enable LTO
Date: Thu, 31 Dec 2026 21:47:45 +0000
Message-ID: <608507.c8266226407@nixpkgs.nixlore.dev>
In-Reply-To: <608507@nixpkgs.nixlore.dev>
References: <608507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608507#issuecomment-8266226407
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not, because jq is still pulled in by things we do build, including most graphics drivers.
