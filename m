From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchRepoProject: Fix buildCommand
Date: Sun, 26 Mar 2017 02:51:59 +0000
Message-ID: <24275.c289254486@nixpkgs.nixlore.dev>
In-Reply-To: <24275@nixpkgs.nixlore.dev>
References: <24275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24275#issuecomment-289254486
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this still doesn't work, and still splits it up into a second line. I think the \ might need to be escaped by a second \.
