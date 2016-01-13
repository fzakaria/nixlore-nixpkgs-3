From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: init at 0.12.0
Date: Wed, 13 Jan 2016 13:24:36 +0000
Message-ID: <12301.c171288520@nixpkgs.nixlore.dev>
In-Reply-To: <12301@nixpkgs.nixlore.dev>
References: <12301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12301#issuecomment-171288520
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a huge addition, thanks!

Please check the travis error, daemonize doesn't build. Make sure you have enabled nix chroots. Also note that the uid 219 is no more available.
