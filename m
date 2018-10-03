From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: use buildFHSUserEnv
Date: Wed, 03 Oct 2018 23:25:00 +0000
Message-ID: <38767.c426835860@nixpkgs.nixlore.dev>
In-Reply-To: <38767@nixpkgs.nixlore.dev>
References: <38767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38767#issuecomment-426835860
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we concerned about downgrading as well? I didn't have to reconfigure when using this PR, so upgrading doesn't seem to damage the library. I can drop this and reconfirm locally, I just want to make sure we don't also need to worry about downgrade.
