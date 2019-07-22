From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin bootstrapping fails on staging-next
Date: Mon, 22 Jul 2019 04:36:30 +0000
Message-ID: <65136.c513636914@nixpkgs.nixlore.dev>
In-Reply-To: <65136@nixpkgs.nixlore.dev>
References: <65136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65136#issuecomment-513636914
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by 3e867d16cde4ecf81d04d41acb99ea464f5c4663. Reverting fixes it
