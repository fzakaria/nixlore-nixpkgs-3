From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis-ci: attempt to fix linux builds
Date: Thu, 16 Jun 2016 12:38:15 +0000
Message-ID: <16022.c226472688@nixpkgs.nixlore.dev>
In-Reply-To: <16022@nixpkgs.nixlore.dev>
References: <16022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16022#issuecomment-226472688
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/NixOS/nixpkgs/commit/5b7c6a11b5d50b8f28f74da828eda07bef806fa2 may have done the trick; I restarted https://travis-ci.org/NixOS/nixpkgs/jobs/138028096 and it now works.
