From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.11 -> 5.0.0
Date: Mon, 22 Oct 2018 22:40:02 +0000
Message-ID: <48783.c432016216@nixpkgs.nixlore.dev>
In-Reply-To: <48783@nixpkgs.nixlore.dev>
References: <48783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48783#issuecomment-432016216
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb afaik redis doesn't use semantic versioning, so this upgrade doesn't have major breaking changes. I've found the following https://aws.amazon.com/redis/Whats_New_Redis5/#Upgrade_considerations but I'm not sure if we should add it to the release notes
