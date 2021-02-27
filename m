From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Sat, 27 Feb 2021 09:56:36 +0000
Message-ID: <67345.c787047052@nixpkgs.nixlore.dev>
In-Reply-To: <67345@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#issuecomment-787047052
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Performs as expected. This is a good escape hatch, also helpful with flakes.
