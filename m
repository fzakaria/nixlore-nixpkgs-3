From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: mark as insecure
Date: Sun, 26 Feb 2017 20:59:01 +0000
Message-ID: <23225.c282586938@nixpkgs.nixlore.dev>
In-Reply-To: <23225@nixpkgs.nixlore.dev>
References: <23225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23225#issuecomment-282586938
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this would be a good use of `meta.knownVulnerabilities`? https://github.com/NixOS/nixpkgs/pull/23130
