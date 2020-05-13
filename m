From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.dropbox: 9.5.0 -> 10.1.1
Date: Wed, 13 May 2020 21:50:29 +0000
Message-ID: <87315.c628264300@nixpkgs.nixlore.dev>
In-Reply-To: <87315@nixpkgs.nixlore.dev>
References: <87315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87315#issuecomment-628264300
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maestral has a new version available: v1.0.2. I just tried to add an overlay to pull this in, and I got the complementary error about dropbox >=10 not being available, so I suppose updating both packages will solve the issue.
