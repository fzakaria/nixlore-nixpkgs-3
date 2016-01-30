From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97 (security fixes)
Date: Sat, 30 Jan 2016 11:40:39 +0000
Message-ID: <12692.c177153373@nixpkgs.nixlore.dev>
In-Reply-To: <12692@nixpkgs.nixlore.dev>
References: <12692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12692#issuecomment-177153373
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no sha256bin32 sha256bin64 hashes for the dev channel because the update.sh script did not add them. I do not believe it would affect the ability to build the current dev channel release.

I only built and tested the stable channel because the stable version is my primary concern.
