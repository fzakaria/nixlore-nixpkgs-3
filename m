From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient service: use `environment.etc`
Date: Sun, 19 Jun 2016 20:55:35 +0000
Message-ID: <16352.c227019794@nixpkgs.nixlore.dev>
In-Reply-To: <16352@nixpkgs.nixlore.dev>
References: <16352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16352#issuecomment-227019794
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keep in mind, rebuild switch will no longer restart the service when the config changes, because the ddclient.service file no longer changes
