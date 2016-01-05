From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facetimehd: PCIe webcam support for Macbooks
Date: Tue, 05 Jan 2016 12:48:48 +0000
Message-ID: <12038.c168990165@nixpkgs.nixlore.dev>
In-Reply-To: <12038@nixpkgs.nixlore.dev>
References: <12038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12038#issuecomment-168990165
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to narrow down the build to cover only >= 3.19 but travis fails due to hitting the max time limit for jobs.
