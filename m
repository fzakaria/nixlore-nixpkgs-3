From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Wed, 30 Sep 2015 20:54:59 +0000
Message-ID: <10158.c144539891@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-144539891
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a possible corner case here. If the user does not specify `services.transmission.settings.download-dir`, I think (s)he will receive an ugly traceback... Can you test it?

(Nitpick, please keep diffs as small as possible. There are two irrelevant hunks in there.)
