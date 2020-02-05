From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFE] Reloadable PostgreSQL
Date: Wed, 05 Feb 2020 03:21:36 +0000
Message-ID: <65296.c582222796@nixpkgs.nixlore.dev>
In-Reply-To: <65296@nixpkgs.nixlore.dev>
References: <65296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65296#issuecomment-582222796
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another mid-term remedy would be to use socket activation, so if postgresql does restart, at least there's only delay instead of connection issues.
