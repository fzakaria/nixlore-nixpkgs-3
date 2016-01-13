From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: init at 0.12.0
Date: Wed, 13 Jan 2016 19:50:16 +0000
Message-ID: <12301.c171412899@nixpkgs.nixlore.dev>
In-Reply-To: <12301@nixpkgs.nixlore.dev>
References: <12301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12301#issuecomment-171412899
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, it's using fetchFromGitHub now. Also fixed a failure in pynacl due to missing pytest for the tests to pass. Hopefully, everything should pass now (I didn't catch any problem with daemonize locally).
