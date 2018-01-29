From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx -t -c: default configuration configured to write to read-only fs
Date: Mon, 29 Jan 2018 11:36:31 +0000
Message-ID: <34378.c361219274@nixpkgs.nixlore.dev>
In-Reply-To: <34378@nixpkgs.nixlore.dev>
References: <34378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34378#issuecomment-361219274
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solution: Default to logging to stderr so that the error log is fed into journald.
