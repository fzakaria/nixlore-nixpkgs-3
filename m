From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra service fails to start in NixOS 17.09
Date: Tue, 03 Oct 2017 20:11:19 +0000
Message-ID: <30004.c333963584@nixpkgs.nixlore.dev>
In-Reply-To: <30004@nixpkgs.nixlore.dev>
References: <30004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30004#issuecomment-333963584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right. I have not set system.stateVersion, so when upgrading to 17.09 I got a new postgresql version and, probably most importantly, a _new services.postgresql.dataDir_! Thanks for the hint! Closing.
