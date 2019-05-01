From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docui: init at 1.0.3
Date: Wed, 01 May 2019 14:49:53 +0000
Message-ID: <60616.r232601152@nixpkgs.nixlore.dev>
In-Reply-To: <60616@nixpkgs.nixlore.dev>
References: <60616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60616#pullrequestreview-232601152
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As @tomberek mentioned, the maintainer should be done in its own commit. Please make sure to rebase over the latest master, as you should be using Go 1.12 to compute the hash. It's different from Go 1.11.
