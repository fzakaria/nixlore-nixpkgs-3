From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add bisq
Date: Mon, 15 Mar 2021 22:44:55 +0000
Message-ID: <69807.c799804511@nixpkgs.nixlore.dev>
In-Reply-To: <69807@nixpkgs.nixlore.dev>
References: <69807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69807#issuecomment-799804511
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixed-point business is proving to be unreliable. It certainly won't be acceptable for Nixpkgs.

Perhaps we can use upstream's .dep package instead of building from source.
