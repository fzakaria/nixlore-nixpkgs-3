From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added xmobar with all_extensions enabled.
Date: Fri, 23 May 2014 14:21:21 +0000
Message-ID: <2728.c44014669@nixpkgs.nixlore.dev>
In-Reply-To: <2728@nixpkgs.nixlore.dev>
References: <2728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2728#issuecomment-44014669
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'd prefer to have _one expression_ that takes boolean arguments like `enableXYZ` etc. to determine which features are enabled and which ones are not.
