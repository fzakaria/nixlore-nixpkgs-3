From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: 3.8.3 -> 3.9.0
Date: Thu, 03 Jan 2019 12:36:32 +0000
Message-ID: <51487.c451131394@nixpkgs.nixlore.dev>
In-Reply-To: <51487@nixpkgs.nixlore.dev>
References: <51487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51487#issuecomment-451131394
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, cloudflare updates work for me without this dependency, but since it's clearly listed in [README](https://github.com/ddclient/ddclient/blob/master/README.md) file, I added it to build inputs as well.
