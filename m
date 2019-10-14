From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Mon, 14 Oct 2019 20:10:13 +0000
Message-ID: <71124.c541893975@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-541893975
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy any success in reproducing?

If you manage to trigger the segfault again, `coredumpctl debug` and then a backtrace might be helpful.
