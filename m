From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: It's branded as thunderbird daily, although it's a release version
Date: Mon, 13 Apr 2020 14:39:21 +0000
Message-ID: <75904.c612926472@nixpkgs.nixlore.dev>
In-Reply-To: <75904@nixpkgs.nixlore.dev>
References: <75904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75904#issuecomment-612926472
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the same logic as in https://github.com/NixOS/nixpkgs/issues/31843 I think we should be able to use the official branding for Thunderbird too. It seems that Debian also renamed Icedove do Thunderbird quite some time ago and I'm pretty sure the wouldn't do so if that was a problem.

I would vote for setting `enableOfficialBranding` to `true` by default.
