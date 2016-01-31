From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox-image module: autoresize root
Date: Sun, 31 Jan 2016 12:19:02 +0000
Message-ID: <12625.c177487112@nixpkgs.nixlore.dev>
In-Reply-To: <12625@nixpkgs.nixlore.dev>
References: <12625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12625#issuecomment-177487112
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Though that would work, I'd rather avoid adding more auto-detection magic to the current code path — maybe using `fileSystems."/".device` instead of full autodetection would do the trick, though.
