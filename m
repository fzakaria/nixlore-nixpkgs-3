From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel-watcher: init at 0.5.0
Date: Sun, 30 Sep 2018 11:46:04 +0000
Message-ID: <47448.r160112197@nixpkgs.nixlore.dev>
In-Reply-To: <47448@nixpkgs.nixlore.dev>
References: <47448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47448#pullrequestreview-160112197
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, however I'd like to understand why it fails to build on ofborg. Are there any other assumptions about the -dep bit that break CI somehow?

Reviewed-by: srhb <srhb@users.noreply.github.com>
