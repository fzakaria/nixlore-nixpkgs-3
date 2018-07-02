From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 2.2.123200.0405 -> 2.2.128100.0627
Date: Mon, 02 Jul 2018 08:55:10 +0000
Message-ID: <42742.c401720256@nixpkgs.nixlore.dev>
In-Reply-To: <42742@nixpkgs.nixlore.dev>
References: <42742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42742#issuecomment-401720256
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tadfisher Does your webcam work in zoom after this change? Mine doesn't, but reverting 81c2f27 fixes it. With this PR I only see a black screen, even though my webcam is on (there's an LED indicator on my laptop)
