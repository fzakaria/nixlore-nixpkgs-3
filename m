From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Multiple buildkite agent support
Date: Mon, 09 Sep 2019 15:01:04 +0000
Message-ID: <59358.c529518679@nixpkgs.nixlore.dev>
In-Reply-To: <59358@nixpkgs.nixlore.dev>
References: <59358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59358#issuecomment-529518679
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole structure moved from `services.buildkite-agent` to `services.buildkite-agents`, wo should be fine :-)

That being said, some of the assertions still show the old naming, and we'd still need some release notes.
