From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 01 Feb 2018 04:28:59 +0000
Message-ID: <34028.r93149476@nixpkgs.nixlore.dev>
In-Reply-To: <34028@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#pullrequestreview-93149476
X-GitHub-Login: ajarara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

A few hiccups upgrading, primarily due to me not having updated in quite a while. Data is preserved in mysql. Previous `piwik` front end login was disabled (almost certainly due to the fact that piwik was removed from /etc/shadow and unix auth requires a unix account, although not sure if the piwik front end uses unix auth).

Anyway, upgrade successful, but there were a few notes you might be interested in. I have a clone pre upgrade attempt if you'd like any questions answered/explored further.

Reviewed-by: ajarara <ajarara@users.noreply.github.com>
