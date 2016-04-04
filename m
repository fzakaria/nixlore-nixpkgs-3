From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conkeror: 1.0pre-20150730 -> 1.0pre-20160130
Date: Mon, 04 Apr 2016 20:44:50 +0000
Message-ID: <14453.c205487408@nixpkgs.nixlore.dev>
In-Reply-To: <14453@nixpkgs.nixlore.dev>
References: <14453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14453#issuecomment-205487408
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you mind sticking to using the ISO date of the revision? Ideally, versions should satisfy `new_version > old_version`, it's not clear to me that the pattern you're using here will do so. Otherwise, this looks good to me. Presumably, this affects the release as well and so ought to be backported there once merged.
