From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Tue, 04 Dec 2018 19:52:54 +0000
Message-ID: <45306.c444234762@nixpkgs.nixlore.dev>
In-Reply-To: <45306@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#issuecomment-444234762
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a brief look at what they actually did to implement "system apps don't need authorization" and I'm not sure that it corresponds to the `system` config option at all. I'll investigate separately.
