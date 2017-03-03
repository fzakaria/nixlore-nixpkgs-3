From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopt.cpp: init at 0.6.2
Date: Fri, 03 Mar 2017 07:58:47 +0000
Message-ID: <23400.c283890143@nixpkgs.nixlore.dev>
In-Reply-To: <23400@nixpkgs.nixlore.dev>
References: <23400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23400#issuecomment-283890143
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens: Thanks for the review. I removed the stdenv.lib redundancy and made both cmake and python (which is used only for the unit tests) compile time dependencies.
