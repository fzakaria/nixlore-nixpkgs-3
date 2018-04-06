From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix wrapper to make proper symlink to icon
Date: Fri, 06 Apr 2018 17:03:25 +0000
Message-ID: <38515.c379315210@nixpkgs.nixlore.dev>
In-Reply-To: <38515@nixpkgs.nixlore.dev>
References: <38515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38515#issuecomment-379315210
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... `firefox` uses the `lib/firefox` prefix, but `firefox-bin` appends the version. Great.
