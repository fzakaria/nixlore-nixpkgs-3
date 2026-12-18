From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vinegar: split with fhs wrapped version
Date: Fri, 18 Dec 2026 22:41:12 +0000
Message-ID: <604321.c7855391182@nixpkgs.nixlore.dev>
In-Reply-To: <604321@nixpkgs.nixlore.dev>
References: <604321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604321#issuecomment-7855391182
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218224112.qKawfShJhRGhEbWFC8jnFY7bmI6Fampfqq4ENB0NGsk@z>

> That makes sense, personally I would make kombucha overridable instead so its version can be managed declaratively with an overlay and make an update script for it as well, but we can also have a separate fhs version similarly to vscode

I'll try doing that and see how it turns out. An update script would certainly be helpful, though it might break sometimes with testing tags getting deleted (Pretty sure the update script gets pre-release tags too right?)
