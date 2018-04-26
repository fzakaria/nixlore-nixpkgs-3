From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium meta error broke the bot testing pipeline
Date: Thu, 26 Apr 2018 22:22:35 +0000
Message-ID: <39575.c384807074@nixpkgs.nixlore.dev>
In-Reply-To: <39575@nixpkgs.nixlore.dev>
References: <39575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39575#issuecomment-384807074
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm very glad you caught me! :)

There's a commit in the pipe already to try and fix the meta check. I don't see any errors on Hydra specifically, only OfBorg. Can you link one?

https://github.com/NixOS/nixpkgs/commit/6ca343103bb8f6a32db5c63c122aad72e0ecbe40
