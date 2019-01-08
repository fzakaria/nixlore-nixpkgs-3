From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twitterBootstrap: 3.3.7 -> 4.2.1
Date: Tue, 08 Jan 2019 13:50:11 +0000
Message-ID: <53635.c452304599@nixpkgs.nixlore.dev>
In-Reply-To: <53635@nixpkgs.nixlore.dev>
References: <53635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53635#issuecomment-452304599
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap 4 is not backwards-compatible with bootstrap 3. Hence a project expecting bootstrap 3 from this package would break upon receiving this update.
