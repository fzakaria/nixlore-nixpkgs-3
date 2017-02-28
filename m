From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: add commonHttpConfig option
Date: Tue, 28 Feb 2017 19:56:31 +0000
Message-ID: <23279.c283144858@nixpkgs.nixlore.dev>
In-Reply-To: <23279@nixpkgs.nixlore.dev>
References: <23279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23279#issuecomment-283144858
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've using `appendHttpConfig` for setting options like `error_log`, `log_format`, or `add_header` and it does seem to work fine for us.

Are there options that have to be defined before the `server` blocks?
