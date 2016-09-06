From: "elasticdog" <elasticdog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transcrypt: 0.9.7 -> 0.9.9
Date: Tue, 06 Sep 2016 20:58:18 +0000
Message-ID: <18370.c245089188@nixpkgs.nixlore.dev>
In-Reply-To: <18370@nixpkgs.nixlore.dev>
References: <18370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18370#issuecomment-245089188
X-GitHub-Login: elasticdog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm thank you for taking the time to review. I've pushed updates based on your feedback. Why would the sha256 checksum change with using `fetchFromGitHub` instead of `fetchurl` despite it ending up pulling down the same URL?
