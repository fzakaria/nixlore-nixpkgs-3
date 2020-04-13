From: "sylv-io" <sylv-io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg fails to use yubikey
Date: Mon, 13 Apr 2020 10:01:30 +0000
Message-ID: <85127.c612836881@nixpkgs.nixlore.dev>
In-Reply-To: <85127@nixpkgs.nixlore.dev>
References: <85127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85127#issuecomment-612836881
X-GitHub-Login: sylv-io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did you enable pcscd deamon ?

In my case I also added the line `reader-port Yubico Yubi` to `.gnupg/scdaemon.conf` (See [Troubleshooting Issues with GPG](https://support.yubico.com/support/solutions/articles/15000011370-troubleshooting-issues-with-gpg)).
