From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 cannot be (cross-)built
Date: Tue, 26 May 2020 13:50:27 +0000
Message-ID: <88554.c634037541@nixpkgs.nixlore.dev>
In-Reply-To: <88554@nixpkgs.nixlore.dev>
References: <88554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88554#issuecomment-634037541
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat any suggestions on how/where to apply such a flag? I can experiment with some guidance.

(Unrelatedly, I’m not sure why nix _allows_ `-Werror` to be enabled at all in the first place, IMHO for the purposes of building nixpkgs `-Werror` should be disabled entirely nixpkgs-wide – we’re not in the business of ensuring code quality)
