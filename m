From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mautrix-*,meowlnir: fix updateScript
Date: Tue, 29 Dec 2026 01:21:29 +0000
Message-ID: <607095.r6538678665@nixpkgs.nixlore.dev>
In-Reply-To: <607095@nixpkgs.nixlore.dev>
References: <607095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607095#pullrequestreview-6538678665
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I really like this approach.
Could the tag and update mechanism be shared between packages to avoid duplication?
For example in #600133: Only provide the version and mkMautrixBridge handles the update script and tag?
