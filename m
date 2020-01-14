From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svxlink: init at 19.09.1
Date: Tue, 14 Jan 2020 19:17:21 +0000
Message-ID: <76990.c574329122@nixpkgs.nixlore.dev>
In-Reply-To: <76990@nixpkgs.nixlore.dev>
References: <76990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76990#issuecomment-574329122
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Thanks a lot for your review. I missed both things actually. Now I fixed it so it's only wrapping `qtel` and not the rest. The spool dir error can be ignored as that is taken from the default configuration file, so it's possible to configure it (and to configure the location of the config file) at runtime.
