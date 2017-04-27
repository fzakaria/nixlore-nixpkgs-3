From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup tahoe module
Date: Thu, 27 Apr 2017 17:42:41 +0000
Message-ID: <25271.c297787474@nixpkgs.nixlore.dev>
In-Reply-To: <25271@nixpkgs.nixlore.dev>
References: <25271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25271#issuecomment-297787474
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `preStart` script should be executed with `set -o errexit`, is that insufficient?
