From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 1.2.1 -> 1.3.0
Date: Sat, 17 Aug 2019 09:47:55 +0000
Message-ID: <66677.c522222690@nixpkgs.nixlore.dev>
In-Reply-To: <66677@nixpkgs.nixlore.dev>
References: <66677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66677#issuecomment-522222690
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like [v1.3.1](https://github.com/matrix-org/synapse/releases/tag/v1.3.1) dropped the the sdnotify dependency again. Seems like they [implemented the functionality manually](https://github.com/matrix-org/synapse/pull/5871).
