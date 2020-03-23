From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mongodb: 3.4.10 -> 4.0.12
Date: Mon, 23 Mar 2020 22:36:40 +0000
Message-ID: <40082.r379873565@nixpkgs.nixlore.dev>
In-Reply-To: <40082@nixpkgs.nixlore.dev>
References: <40082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40082#pullrequestreview-379873565
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. As @dasJ already mentioned, this should go into 20.03, otherwise we'll only ship unsecure versions of mongodb which isn't a good idea IMHO.

I just tested `mongodb` with the aarch64 commnunity builder and it appears to work fine, so unmarked it as broken.

Are there any more things that would keep us from merging this PR?

@GrahamcOfBorg test mongodb

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
