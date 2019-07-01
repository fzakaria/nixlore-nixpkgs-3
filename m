From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: fix extraIntegrations
Date: Mon, 01 Jul 2019 15:34:20 +0000
Message-ID: <63864.c507315352@nixpkgs.nixlore.dev>
In-Reply-To: <63864@nixpkgs.nixlore.dev>
References: <63864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63864#issuecomment-507315352
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah right, you can't remove the second line. But I think it doesn't need to be inside the derivation - you can move it up into the `let` expression.
