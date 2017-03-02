From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins-job-builder: allow setting access tokens for reloading
Date: Thu, 02 Mar 2017 06:54:28 +0000
Message-ID: <23381.c283572235@nixpkgs.nixlore.dev>
In-Reply-To: <23381@nixpkgs.nixlore.dev>
References: <23381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23381#issuecomment-283572235
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a plan to suggest upstream to support SIGHUP (or any local system "reload" hook really) but never got that far. I don't like putting secrets in the nix store.

For now (although it's been a while since I used it) I've been running "systemctl restart jenkins" to reload the config. Not ideal.

I think we should merge this.
