From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.10.0 -> 1.10.6
Date: Sun, 13 May 2018 18:38:45 +0000
Message-ID: <40451.c388647009@nixpkgs.nixlore.dev>
In-Reply-To: <40451@nixpkgs.nixlore.dev>
References: <40451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40451#issuecomment-388647009
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libinput` was bumped to 1.10.3 in #38202 , which was merged to staging because it's a mass rebuild. Please rebase your change on staging and open a new PR (changing base of an open PR to staging is likely to create a mess).
