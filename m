From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rspamd: disable allow_file_and_shm_inputs for workers
Date: Mon, 14 Dec 2026 22:00:36 +0000
Message-ID: <602421.r6340388956@nixpkgs.nixlore.dev>
In-Reply-To: <602421@nixpkgs.nixlore.dev>
References: <602421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602421#pullrequestreview-6340388956
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I dislike that the option corresponds 1:1 to an rspam directive but uses a different name than what rspamd uses. This obfuscates the option and makes it harder to discover upstream FAQs or documentation, e.g. via Google.
