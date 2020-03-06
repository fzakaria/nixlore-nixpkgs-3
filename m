From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.somajo: init at 2.0.4
Date: Fri, 06 Mar 2020 16:39:17 +0000
Message-ID: <81279.c595853225@nixpkgs.nixlore.dev>
In-Reply-To: <81279@nixpkgs.nixlore.dev>
References: <81279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81279#issuecomment-595853225
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to 2.0.4. @jonringer , this version fixes a race condition https://github.com/tsproisl/SoMaJo/commit/fa67aa70a208316378940a872083bd2282927ad4 , maybe this was the hang that you ran into?
